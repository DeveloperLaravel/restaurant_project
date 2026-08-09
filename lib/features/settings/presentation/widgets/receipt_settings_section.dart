import 'package:flutter/material.dart';
import '../../domain/entities/printer_paper_width.dart';
import 'settings_section_card.dart';

class ReceiptSettingsSection extends StatelessWidget {
  const ReceiptSettingsSection({
    required this.currencyController,
    required this.footerController,
    required this.taxPercent,
    required this.paperWidth,
    required this.printAfterSale,
    required this.showPhone,
    required this.showAddress,
    required this.onCurrencyChanged,
    required this.onFooterChanged,
    required this.onTaxChanged,
    required this.onPaperWidthChanged,
    required this.onPrintAfterSaleChanged,
    required this.onShowPhoneChanged,
    required this.onShowAddressChanged,
    super.key,
  });

  final TextEditingController currencyController;
  final TextEditingController footerController;
  final int taxPercent;
  final PrinterPaperWidth paperWidth;
  final bool printAfterSale;
  final bool showPhone;
  final bool showAddress;

  final ValueChanged<String> onCurrencyChanged;
  final ValueChanged<String> onFooterChanged;
  final ValueChanged<int> onTaxChanged;
  final ValueChanged<PrinterPaperWidth> onPaperWidthChanged;
  final ValueChanged<bool> onPrintAfterSaleChanged;
  final ValueChanged<bool> onShowPhoneChanged;
  final ValueChanged<bool> onShowAddressChanged;

  @override
  Widget build(BuildContext context) {
    return SettingsSectionCard(
      title: 'إعدادات الفاتورة',
      icon: Icons.receipt_long_outlined,
      child: Column(
        children: [
          TextField(
            controller: currencyController,
            onChanged: onCurrencyChanged,
            decoration: const InputDecoration(
              labelText: 'رمز العملة',
              prefixIcon: Icon(Icons.currency_exchange),
            ),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<int>(
            initialValue: taxPercent,
            decoration: const InputDecoration(
              labelText: 'الضريبة الافتراضية',
              prefixIcon: Icon(Icons.percent),
            ),
            items: List.generate(
              31,
              (index) => DropdownMenuItem(
                value: index,
                child: Text('$index%'),
              ),
            ),
            onChanged: (value) {
              if (value != null) onTaxChanged(value);
            },
          ),
          const SizedBox(height: 12),
          SegmentedButton<PrinterPaperWidth>(
            segments: const [
              ButtonSegment(
                value: PrinterPaperWidth.mm58,
                label: Text('58mm'),
              ),
              ButtonSegment(
                value: PrinterPaperWidth.mm80,
                label: Text('80mm'),
              ),
            ],
            selected: {paperWidth},
            onSelectionChanged: (values) {
              onPaperWidthChanged(values.first);
            },
          ),
          const SizedBox(height: 12),
          TextField(
            controller: footerController,
            onChanged: onFooterChanged,
            maxLines: 2,
            decoration: const InputDecoration(
              labelText: 'رسالة أسفل الفاتورة',
              hintText: 'شكراً لزيارتكم',
            ),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: printAfterSale,
            onChanged: onPrintAfterSaleChanged,
            title: const Text('الطباعة تلقائيًا بعد البيع'),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: showPhone,
            onChanged: onShowPhoneChanged,
            title: const Text('إظهار الهاتف في الفاتورة'),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: showAddress,
            onChanged: onShowAddressChanged,
            title: const Text('إظهار العنوان في الفاتورة'),
          ),
        ],
      ),
    );
  }
}
