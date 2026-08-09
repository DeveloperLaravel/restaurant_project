import 'package:flutter/material.dart';
import 'settings_section_card.dart';

class GeneralSettingsSection extends StatelessWidget {
  const GeneralSettingsSection({
    required this.confirmDelete,
    required this.enableSounds,
    required this.onConfirmDeleteChanged,
    required this.onSoundsChanged,
    super.key,
  });

  final bool confirmDelete;
  final bool enableSounds;
  final ValueChanged<bool> onConfirmDeleteChanged;
  final ValueChanged<bool> onSoundsChanged;

  @override
  Widget build(BuildContext context) {
    return SettingsSectionCard(
      title: 'إعدادات عامة',
      icon: Icons.tune,
      child: Column(
        children: [
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: confirmDelete,
            onChanged: onConfirmDeleteChanged,
            title: const Text('طلب تأكيد قبل الحذف'),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: enableSounds,
            onChanged: onSoundsChanged,
            title: const Text('أصوات التنبيه'),
          ),
        ],
      ),
    );
  }
}
