import 'package:flutter/material.dart';

import 'linear_chart_painter.dart';

class StockCardWidget extends StatefulWidget {
  const StockCardWidget({super.key});

  @override
  State<StockCardWidget> createState() => _StockCardWidgetState();
}

class _StockCardWidgetState extends State<StockCardWidget> {
  String _selectedPeriod = '1D';
  final List<String> _periods = ['1D', '1M', '1Y', '3Y', '5Y', 'All'];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1B5E3B).withOpacity(0.12),
            blurRadius: 50,
            offset: const Offset(0, 12),
          ),

          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            Column(
              children: [
                const SizedBox(height: 20),

                const Text(
                  'Apple Inc.',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Colors.black54,
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  '\$195.31',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 8),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(
                        Icons.arrow_upward,
                        size: 14,
                        color: Color(0xFF2E7D32),
                      ),
                      SizedBox(width: 3),
                      Text(
                        '\$2.34 today',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF2E7D32),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                SizedBox(
                  height: 100,
                  width: double.infinity,
                  child: CustomPaint(
                    painter: LineChartPainter(period: _selectedPeriod),
                  ),
                ),

                const SizedBox(height: 14),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: _periods.map((p) {
                    final selected = _selectedPeriod == p;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedPeriod = p;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: selected
                                  ? const Color(0xFF1B5E3B)
                                  : Colors.transparent,
                              width: 2,
                            ),
                          ),
                        ),
                        child: Text(
                          p,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: selected
                                ? FontWeight.w700
                                : FontWeight.w400,
                            color: selected
                                ? const Color(0xFF1B5E3B)
                                : Colors.grey,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),

            Positioned(
              top: -40,
              child: Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.apple, color: Colors.white, size: 30),
              ),
            ),
          ],
        ),
      ),
    );
  }
}