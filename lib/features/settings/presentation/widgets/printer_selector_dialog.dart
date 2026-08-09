import 'package:flutter/material.dart';
import '../../../../core/printer/printer_device.dart';
import '../../../../core/printer/printer_service.dart';

class PrinterSelectorResult {
  const PrinterSelectorResult({
    required this.name,
    required this.address,
  });

  final String name;
  final String address;
}

class PrinterSelectorDialog extends StatefulWidget {
  const PrinterSelectorDialog({
    required this.printerService,
    super.key,
  });

  final PrinterService printerService;

  @override
  State<PrinterSelectorDialog> createState() =>
      _PrinterSelectorDialogState();
}

class _PrinterSelectorDialogState extends State<PrinterSelectorDialog> {
  late Future<List<PrinterDevice>> _devices;

  @override
  void initState() {
    super.initState();
    _devices = widget.printerService.getPairedDevices();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('اختيار الطابعة'),
      content: SizedBox(
        width: 480,
        height: 380,
        child: FutureBuilder<List<PrinterDevice>>(
          future: _devices,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(child: Text(snapshot.error.toString()));
            }

            final devices = snapshot.data ?? const [];
            if (devices.isEmpty) {
              return const Center(
                child: Text('لا توجد طابعات Bluetooth مقترنة'),
              );
            }

            return ListView.separated(
              itemCount: devices.length,
              // ignore: unnecessary_underscores
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final device = devices[index];

                return ListTile(
                  leading: const Icon(Icons.print_outlined),
                  title: Text(device.name),
                  subtitle: Text(device.address),
                  trailing: device.isConnected
                      ? const Icon(Icons.check_circle)
                      : null,
                  onTap: () {
                    Navigator.pop(
                      context,
                      PrinterSelectorResult(
                        name: device.name,
                        address: device.address,
                      ),
                    );
                  },
                );
              },
            );
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('إغلاق'),
        ),
      ],
    );
  }
}
