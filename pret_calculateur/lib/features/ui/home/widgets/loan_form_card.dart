import 'package:material_ui/material_ui.dart';
import 'package:pret_calculateur/config/app_color.dart';
import 'package:pret_calculateur/features/ui/core/animated_button.dart';

class LoanFormCard extends StatefulWidget {
  final void Function(double capital, double rate, double years) onCalculate;

  const LoanFormCard({super.key, required this.onCalculate});

  @override
  State<LoanFormCard> createState() => _LoanFormCardState();
}

class _LoanFormCardState extends State<LoanFormCard> {
  final _capitalController = TextEditingController();
  final _rateController = TextEditingController();
  final _durationController = TextEditingController();

  @override
  void dispose() {
    _capitalController.dispose();
    _rateController.dispose();
    _durationController.dispose();
    super.dispose();
  }

  double? _parse(String text) {
    return double.tryParse(text.trim().replaceAll(',', '.'));
  }

  void _onCalculatePressed() {
    final capital = _parse(_capitalController.text);
    final rate = _parse(_rateController.text);
    final years = _parse(_durationController.text);

    if (capital == null || rate == null || years == null) return;
    if (capital <= 0 || rate < 0 || years <= 0) return;

    FocusScope.of(context).unfocus();
    widget.onCalculate(capital, rate, years);
  }

  @override
  Widget build(BuildContext context) {
    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(28),
      borderSide: const BorderSide(color: AppColor.black, width: 1),
    );
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColor.background,
        borderRadius: BorderRadius.circular(34),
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
          const SizedBox(height: 9),
          TextField(
            controller: _capitalController,
            cursorColor: AppColor.black,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: 'Capital',
              floatingLabelBehavior: FloatingLabelBehavior.always,
              labelStyle: const TextStyle(color: AppColor.black, fontSize: 18),
              filled: true,
              fillColor: const Color(0xFFFEFDFC),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 10,
              ),
              border: inputBorder,
              enabledBorder: inputBorder,
              focusedBorder: inputBorder,
            ),
          ),

          const SizedBox(height: 15),
          TextField(
            controller: _rateController,
            cursorColor: AppColor.black,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: 'Taux d\'intérêt annuel \$',
              floatingLabelBehavior: FloatingLabelBehavior.always,
              labelStyle: const TextStyle(color: AppColor.black, fontSize: 18),
              filled: true,
              fillColor: const Color(0xFFFEFDFC),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 10,
              ),
              border: inputBorder,
              enabledBorder: inputBorder,
              focusedBorder: inputBorder,
            ),
          ),

          const SizedBox(height: 15),
          TextField(
            controller: _durationController,
            cursorColor: AppColor.black,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: 'Durée',
              floatingLabelBehavior: FloatingLabelBehavior.always,
              labelStyle: const TextStyle(color: AppColor.black, fontSize: 18),
              filled: true,
              fillColor: const Color(0xFFFEFDFC),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 10,
              ),
              border: inputBorder,
              enabledBorder: inputBorder,
              focusedBorder: inputBorder,
            ),
          ),

          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: AnimatedButton(
              label: 'calculer',
              expanded: true,
              height: 60,
              onPressed: _onCalculatePressed,
            ),
          ),
        ],
      ),
    );
  }
}

//
