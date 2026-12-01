import 'package:material_ui/material_ui.dart';
import 'package:pret_calculateur/config/app_color.dart';
import 'package:pret_calculateur/features/ui/core/animated_button.dart';

String _format(double value) {
  return value.toStringAsFixed(2).replaceAll('.', ',');
}

class ResultCard extends StatelessWidget {
  final double interestPerYear;
  final double totalInterest;
  final double totalAmount;

  const ResultCard({
    super.key,
    required this.interestPerYear,
    required this.totalInterest,
    required this.totalAmount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColor.infobackground,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: AppColor.black.withValues(alpha: 0.25),
            blurRadius: 30,
            offset: const Offset(0, 12),
          ),
        ],
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: AnimatedButton(
              label: 'EFFACER',
              radius: 10,
              fontSize: 12,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              onPressed: () {},
            ),
          ),
          const SizedBox(height: 24),
          _ResultRow(label: 'Intérêt par an', value: _format(interestPerYear)),
          const SizedBox(height: 8),
          _ResultRow(label: 'Intérêts totaux', value: _format(totalInterest)),
          const SizedBox(height: 8),
          _ResultRow(label: 'Montant total', value: _format(totalAmount)),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  final String label;
  final String value;

  const _ResultRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: AppColor.champtext, fontSize: 16),
        ),
        Text(
          value,
          style: const TextStyle(color: AppColor.champtext, fontSize: 16),
        ),
      ],
    );
  }
}
