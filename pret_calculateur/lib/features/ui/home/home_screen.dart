import 'package:material_ui/material_ui.dart';

import 'widgets/home_app_bar.dart';
import 'widgets/loan_form_card.dart';
import 'widgets/result_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _hasResult = false;
  double _interestPerYear = 0;
  double _totalInterest = 0;
  double _totalAmount = 0;

  void _calculate(double capital, double rate, double years) {
    final interestPerYear = capital * rate / 100;
    final totalInterest = interestPerYear * years;

    setState(() {
      _interestPerYear = interestPerYear;
      _totalInterest = totalInterest;
      _totalAmount = capital + totalInterest;
      _hasResult = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const HomeAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LoanFormCard(onCalculate: _calculate),
            if (_hasResult) ...[
              const SizedBox(height: 24),
              ResultCard(
                interestPerYear: _interestPerYear,
                totalInterest: _totalInterest,
                totalAmount: _totalAmount,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
