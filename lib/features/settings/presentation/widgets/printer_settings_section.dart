import 'package:flutter/material.dart';
import 'settings_section_card.dart';

class PrinterSettingsSection extends StatelessWidget {
  const PrinterSettingsSection({
    required this.printerName,
    required this.printerAddress,
    required this.autoConnect,
    required this.onChoosePrinter,
    required this.onTestPrint,
    required this.onAutoConnectChanged,
    super.key,
  });

  final String? printerName;
  final String? printerAddress;
  final bool autoConnect;
  final VoidCallback onChoosePrinter;
  final VoidCallback onTestPrint;
  final ValueChanged<bool> onAutoConnectChanged;

  @override
  Widget build(BuildContext context) {
    final hasPrinter = printerAddress?.trim().isNotEmpty == true;

    return SettingsSectionCard(
      title: 'الطابعة',
      icon: Icons.print_outlined,
      child: Column(
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              child: Icon(
                hasPrinter ? Icons.print : Icons.print_disabled_outlined,
              ),
            ),
            title: Text(printerName ?? 'لم يتم اختيار طابعة'),
            subtitle: printerAddress == null ? null : Text(printerAddress!),
            trailing: FilledButton.tonal(
              onPressed: onChoosePrinter,
              child: const Text('اختيار'),
            ),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: autoConnect,
            onChanged: onAutoConnectChanged,
            title: const Text('الاتصال تلقائيًا بالطابعة'),
          ),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: hasPrinter ? onTestPrint : null,
              icon: const Icon(Icons.print_outlined),
              label: const Text('اختبار الطباعة'),
            ),
          ),
        ],
      ),
    );
  }
}
