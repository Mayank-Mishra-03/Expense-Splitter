import 'package:expense_splitter/theme/app_theme.dart';
import 'package:expense_splitter/widgets/custom_card.dart';
import 'package:expense_splitter/widgets/expense_item.dart';
import 'package:flutter/material.dart';

class GroupDetailsScreen extends StatelessWidget {
  const GroupDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              _buildSliverAppBar(context),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      // Spending Summary Row
                      Row(
                        children: [
                          Expanded(
                            child: _buildSummaryBox(
                              context,
                              "TOTAL SPENDING",
                              "\$2,450.00",
                              Colors.white,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildSummaryBox(
                              context,
                              "YOUR SHARE",
                              "\$612.50",
                              AppTheme.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // Toggle Buttons
                      Container(
                        decoration: BoxDecoration(
                          color: AppTheme.surface,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: AppTheme.primary,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                alignment: Alignment.center,
                                child: const Text(
                                  "Expenses",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                alignment: Alignment.center,
                                child: const Text(
                                  "Balances",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Month Header
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "OCTOBER 2023",
                          style: TextStyle(
                            color: Colors.grey,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Expense List
                      _buildExpenseList(),

                      // Bottom Padding for FAB
                      const SizedBox(height: 80),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Settle Up Button
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: AppTheme.primary,
                foregroundColor: Colors.black,
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.payments_outlined),
                  SizedBox(width: 8),
                  Text("Settle Up", style: TextStyle(fontSize: 18)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 250.0,
      pinned: true,
      backgroundColor: AppTheme.background,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, size: 20),
        onPressed: () => Navigator.pop(context),
      ),
      actions: [
        IconButton(icon: const Icon(Icons.more_horiz), onPressed: () {}),
      ],
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: false,
        titlePadding: const EdgeInsets.only(left: 20, bottom: 20),
        title: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              "ACTIVE TRIP",
              style: TextStyle(
                color: AppTheme.primary,
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            Text(
              "Trip to Goa",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        background: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              'https://images.unsplash.com/photo-1512343879784-a960bf40e7f2?w=500',
              fit: BoxFit.cover,
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black26,
                    Colors.transparent,
                    Colors.black54,
                    Color(0xFF112118),
                  ],
                  stops: [0.0, 0.4, 0.8, 1.0],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryBox(
    BuildContext context,
    String title,
    String amount,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            amount,
            style: TextStyle(
              color: color,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpenseList() {
    return Column(
      children: [
        CustomCard(
          padding: EdgeInsets.zero,
          color: Colors.transparent,
          child: ExpenseItem(
            icon: Icons.flight_takeoff,
            iconColor: const Color(0xFF4DA6FF),
            iconBgColor: const Color(0xFF4DA6FF).withValues(alpha: 0.1),
            title: "Indigo Flight",
            subtitle: "Oct 12 • Paid by Alex",
            amount: "-\$150.00",
            debtStatus: "YOU OWE \$37.50",
            isPositive: false,
          ),
        ),
        CustomCard(
          padding: EdgeInsets.zero,
          color: Colors.transparent,
          child: ExpenseItem(
            icon: Icons.restaurant,
            iconColor: const Color(0xFFFFA500),
            iconBgColor: const Color(0xFFFFA500).withValues(alpha: 0.1),
            title: "Beach Shack...",
            subtitle: "Oct 13 • Paid by You",
            amount: "\$320.00",
            debtStatus: "YOU ARE OWED \$240.00",
            isPositive: true,
          ),
        ),
        CustomCard(
          padding: EdgeInsets.zero,
          color: Colors.transparent,
          child: ExpenseItem(
            icon: Icons.apartment, // Villa
            iconColor: const Color(0xFF9C27B0),
            iconBgColor: const Color(
              0xFF9C27B0,
            ).withValues(alpha: 0.1), // Purple
            title: "Villa Stay - North Goa",
            subtitle: "Oct 14 • Paid by Sarah",
            amount: "-\$1,200.00",
            debtStatus: "YOU OWE \$300.00",
            isPositive: false,
          ),
        ),
        CustomCard(
          padding: EdgeInsets.zero,
          color: Colors.transparent,
          child: ExpenseItem(
            icon: Icons.moped, // Scooter
            iconColor: const Color(0xFF00E055),
            iconBgColor: const Color(0xFF00E055).withValues(alpha: 0.1),
            title: "Scooter Rentals",
            subtitle: "Oct 15 • Paid by You",
            amount: "\$80.00",
            debtStatus: "YOU ARE OWED \$60.00",
            isPositive: true,
          ),
        ),
      ],
    );
  }
}
