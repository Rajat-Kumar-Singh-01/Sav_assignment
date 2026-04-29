import 'package:flutter/material.dart';
import 'package:sav_assignment/widgets/invest_card_widget.dart';
import 'package:sav_assignment/widgets/auto_invest_banner_widget.dart';
import 'package:sav_assignment/widgets/insights_card_widget.dart';
import 'package:sav_assignment/widgets/similar_widget.dart';
import 'package:sav_assignment/widgets/stock_card_widget.dart';
import 'package:sav_assignment/widgets/top_bar_widget.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F3F5),
      body: SafeArea(
        child: Column(
          children: [
            TopBarWidget(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    const SizedBox(height: 40),
                    StockCardWidget(),
                    const SizedBox(height: 30),
                    InsightsCardWidget(),
                    const SizedBox(height: 50),
                    AutoInvestBannerWidget(),
                    const SizedBox(height: 30),
                    SimilarWidget(),
                    const SizedBox(height: 120),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomSheet: Wrap(children: [InvestBottomsheet()]),
    );
  }
  }
