import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/printer/printer_service.dart';
import '../bloc/settings_bloc.dart';
import '../bloc/settings_event.dart';
import '../bloc/settings_state.dart';
import '../widgets/general_settings_section.dart';
import '../widgets/printer_selector_dialog.dart';
import '../widgets/printer_settings_section.dart';
import '../widgets/receipt_settings_section.dart';
import '../widgets/restaurant_settings_section.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({
    required this.printerService,
    super.key,
  });

  final PrinterService printerService;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _address = TextEditingController();
  final _taxNumber = TextEditingController();
  final _currency = TextEditingController();
  final _footer = TextEditingController();

  int? _loadedId;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _address.dispose();
    _taxNumber.dispose();
    _currency.dispose();
    _footer.dispose();
    super.dispose();
  }

  void _sync(SettingsState state) {
    final settings = state.settings;
    if (settings == null) return;

    if (_loadedId == settings.id && state.hasChanges) return;

    _loadedId = settings.id;

    _setText(_name, settings.restaurantName);
    _setText(_phone, settings.phone ?? '');
    _setText(_address, settings.address ?? '');
    _setText(_taxNumber, settings.taxNumber ?? '');
    _setText(_currency, settings.currencySymbol);
    _setText(_footer, settings.receiptFooter ?? '');
  }

  void _setText(TextEditingController controller, String value) {
    if (controller.text == value) return;

    controller.value = controller.value.copyWith(
      text: value,
      selection: TextSelection.collapsed(offset: value.length),
      composing: TextRange.empty,
    );
  }

  Future<void> _choosePrinter(BuildContext context) async {
    final result = await showDialog<PrinterSelectorResult>(
      context: context,
      builder: (_) => PrinterSelectorDialog(
        printerService: widget.printerService,
      ),
    );

    if (result == null || !context.mounted) return;

    context.read<SettingsBloc>().add(
          SettingsEvent.printerSelected(
            name: result.name,
            address: result.address,
          ),
        );
  }

  Future<void> _testPrint(BuildContext context) async {
    final settings = context.read<SettingsBloc>().state.settings;
    if (settings?.printerAddress == null) return;

    try {
      final connected = await widget.printerService.isConnected;

      if (!connected) {
        final devices = await widget.printerService.getPairedDevices();

        final matches = devices.where(
          (device) => device.address == settings!.printerAddress,
        );

        if (matches.isEmpty) {
          throw Exception('الطابعة المختارة غير متاحة');
        }

        await widget.printerService.connect(matches.first);
      }

      await widget.printerService.testPrint();

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تم إرسال اختبار الطباعة'),
        ),
      );
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString().replaceFirst('Exception: ', ''),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SettingsBloc, SettingsState>(
      listener: (context, state) {
        if (state.status == SettingsProcessStatus.success &&
            state.message != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(state.message!)));
        }

        if (state.status == SettingsProcessStatus.failure &&
            state.message != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(state.message!),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
        }
      },
      builder: (context, state) {
        _sync(state);

        if (state.status == SettingsProcessStatus.loading &&
            state.settings == null) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final settings = state.settings;

        if (settings == null) {
          return const Scaffold(
            body: Center(
              child: Text('تعذر تحميل الإعدادات'),
            ),
          );
        }

        final saving = state.status == SettingsProcessStatus.saving;

        return Scaffold(
          appBar: AppBar(
            title: const Text('الإعدادات'),
            actions: [
              TextButton.icon(
                onPressed: state.hasChanges && !saving
                    ? () => context.read<SettingsBloc>().add(
                          const SettingsEvent.saveRequested(),
                        )
                    : null,
                icon: saving
                    ? const SizedBox.square(
                        dimension: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.save_outlined),
                label: const Text('حفظ'),
              ),
              const SizedBox(width: 8),
            ],
          ),
          body: LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 1000;

              final left = Column(
                children: [
                  RestaurantSettingsSection(
                    nameController: _name,
                    phoneController: _phone,
                    addressController: _address,
                    taxNumberController: _taxNumber,
                    onNameChanged: (v) => context.read<SettingsBloc>().add(
                          SettingsEvent.restaurantNameChanged(v),
                        ),
                    onPhoneChanged: (v) => context.read<SettingsBloc>().add(
                          SettingsEvent.phoneChanged(v),
                        ),
                    onAddressChanged: (v) => context.read<SettingsBloc>().add(
                          SettingsEvent.addressChanged(v),
                        ),
                    onTaxNumberChanged: (v) =>
                        context.read<SettingsBloc>().add(
                              SettingsEvent.taxNumberChanged(v),
                            ),
                  ),
                  const SizedBox(height: 12),
                  ReceiptSettingsSection(
                    currencyController: _currency,
                    footerController: _footer,
                    taxPercent: settings.defaultTaxPercent,
                    paperWidth: settings.paperWidth,
                    printAfterSale: settings.printAfterSale,
                    showPhone: settings.showRestaurantPhoneOnReceipt,
                    showAddress: settings.showRestaurantAddressOnReceipt,
                    onCurrencyChanged: (v) =>
                        context.read<SettingsBloc>().add(
                              SettingsEvent.currencyChanged(v),
                            ),
                    onFooterChanged: (v) =>
                        context.read<SettingsBloc>().add(
                              SettingsEvent.receiptFooterChanged(v),
                            ),
                    onTaxChanged: (v) =>
                        context.read<SettingsBloc>().add(
                              SettingsEvent.taxPercentChanged(v),
                            ),
                    onPaperWidthChanged: (v) =>
                        context.read<SettingsBloc>().add(
                              SettingsEvent.paperWidthChanged(v),
                            ),
                    onPrintAfterSaleChanged: (v) =>
                        context.read<SettingsBloc>().add(
                              SettingsEvent.printAfterSaleChanged(v),
                            ),
                    onShowPhoneChanged: (v) =>
                        context.read<SettingsBloc>().add(
                              SettingsEvent.showPhoneChanged(v),
                            ),
                    onShowAddressChanged: (v) =>
                        context.read<SettingsBloc>().add(
                              SettingsEvent.showAddressChanged(v),
                            ),
                  ),
                ],
              );

              final right = Column(
                children: [
                  PrinterSettingsSection(
                    printerName: settings.printerName,
                    printerAddress: settings.printerAddress,
                    autoConnect: settings.printerAutoConnect,
                    onChoosePrinter: () => _choosePrinter(context),
                    onTestPrint: () => _testPrint(context),
                    onAutoConnectChanged: (v) =>
                        context.read<SettingsBloc>().add(
                              SettingsEvent.printerAutoConnectChanged(v),
                            ),
                  ),
                  const SizedBox(height: 12),
                  GeneralSettingsSection(
                    confirmDelete: settings.requireConfirmBeforeDelete,
                    enableSounds: settings.enableSounds,
                    onConfirmDeleteChanged: (v) =>
                        context.read<SettingsBloc>().add(
                              SettingsEvent.confirmDeleteChanged(v),
                            ),
                    onSoundsChanged: (v) =>
                        context.read<SettingsBloc>().add(
                              SettingsEvent.soundsChanged(v),
                            ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.restart_alt),
                      title: const Text('إعادة الإعدادات الافتراضية'),
                      subtitle: const Text(
                        'لا يحذف المنتجات أو المبيعات',
                      ),
                      trailing: FilledButton.tonal(
                        onPressed: saving
                            ? null
                            : () => context.read<SettingsBloc>().add(
                                  const SettingsEvent.resetRequested(),
                                ),
                        child: const Text('إعادة'),
                      ),
                    ),
                  ),
                ],
              );

              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  if (wide)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: left),
                        const SizedBox(width: 16),
                        Expanded(child: right),
                      ],
                    )
                  else ...[
                    left,
                    const SizedBox(height: 12),
                    right,
                  ],
                ],
              );
            },
          ),
        );
      },
    );
  }
}
