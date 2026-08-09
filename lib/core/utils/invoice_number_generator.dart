class InvoiceNumberGenerator {
  const InvoiceNumberGenerator();

  String call({
    required int sequence,
    DateTime? now,
  }) {
    final date = now ?? DateTime.now();

    final y = date.year.toString();
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    final seq = sequence.toString().padLeft(5, '0');

    return '$y$m$d-$seq';
  }
}
