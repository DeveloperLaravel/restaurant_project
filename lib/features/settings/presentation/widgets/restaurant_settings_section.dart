import 'package:flutter/material.dart';
import 'settings_section_card.dart';

class RestaurantSettingsSection extends StatelessWidget {
  const RestaurantSettingsSection({
    required this.nameController,
    required this.phoneController,
    required this.addressController,
    required this.taxNumberController,
    required this.onNameChanged,
    required this.onPhoneChanged,
    required this.onAddressChanged,
    required this.onTaxNumberChanged,
    super.key,
  });

  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController addressController;
  final TextEditingController taxNumberController;

  final ValueChanged<String> onNameChanged;
  final ValueChanged<String> onPhoneChanged;
  final ValueChanged<String> onAddressChanged;
  final ValueChanged<String> onTaxNumberChanged;

  @override
  Widget build(BuildContext context) {
    return SettingsSectionCard(
      title: 'بيانات المطعم',
      icon: Icons.storefront_outlined,
      child: Column(
        children: [
          TextField(
            controller: nameController,
            onChanged: onNameChanged,
            decoration: const InputDecoration(
              labelText: 'اسم المطعم',
              prefixIcon: Icon(Icons.restaurant),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: phoneController,
            onChanged: onPhoneChanged,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: 'رقم الهاتف',
              prefixIcon: Icon(Icons.phone_outlined),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: addressController,
            onChanged: onAddressChanged,
            decoration: const InputDecoration(
              labelText: 'العنوان',
              prefixIcon: Icon(Icons.location_on_outlined),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: taxNumberController,
            onChanged: onTaxNumberChanged,
            decoration: const InputDecoration(
              labelText: 'الرقم الضريبي',
              prefixIcon: Icon(Icons.account_balance_outlined),
            ),
          ),
        ],
      ),
    );
  }
}
