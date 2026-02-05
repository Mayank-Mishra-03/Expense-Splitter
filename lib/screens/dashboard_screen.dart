import 'package:expense_splitter/theme/app_theme.dart';
import 'package:expense_splitter/widgets/bottom_nav_bar.dart';
import 'package:expense_splitter/widgets/custom_card.dart';
import 'package:expense_splitter/widgets/expense_item.dart';
import 'dart:ui';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              _buildHeader(),
              const SizedBox(height: 24),

              // Total Balance Card
              _buildTotalBalanceCard(),
              const SizedBox(height: 16),

              // Owe/Owed Summary
              Row(
                children: [
                  Expanded(
                    child: _buildSummaryCard(
                      "You are owed",
                      "₹600.00",
                      "+5.2%",
                      true,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildSummaryCard(
                      "You owe",
                      "₹150.00",
                      "-2.1%",
                      false,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Active Groups Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Active Groups",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "See all",
                      style: TextStyle(color: AppTheme.primary),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Groups Grid (2x2)
              // The design shows a grid or a horizontal list wrapping.
              // Given the layout, it looks like a GridView or just Rows/Cols.
              // Let's implement as a Wrap or Grid for flexibility, but for exact UI 2 rows of 2 seems right.
              _buildGroupsGrid(),

              const SizedBox(height: 32),

              // Recent Activity Header
              Text(
                "Recent Activity",
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),

              // Recent Activity List
              _buildRecentActivityList(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage(
                'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200',
              ), // Placeholder avatar
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Hello,",
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: Colors.white70),
                ),
                Text(
                  "Alex Johnson",
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            shape: BoxShape.circle,
          ),
          child: Stack(
            children: [
              const Icon(Icons.notifications_none_rounded, color: Colors.white),
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppTheme.primary,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTotalBalanceCard() {
    return CustomCard(
      color: const Color(0xFF1E2E25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Total Balance",
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: Colors.white70),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                "+₹450.00",
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: AppTheme.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 32,
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.primary.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  "+10%",
                  style: TextStyle(
                    color: AppTheme.primary,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(
    String title,
    String amount,
    String percentage,
    bool isPositive,
  ) {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 8),
          Text(
            amount,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            percentage,
            style: TextStyle(
              color: isPositive ? AppTheme.primary : const Color(0xFFFF6B6B),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGroupsGrid() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildGroupCard(
                "Trip to Goa",
                "You are owed ₹200",
                'https://images.unsplash.com/photo-1512343879784-a960bf40e7f2?w=500',
                true,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildGroupCard(
                "Roommates",
                "Settled up",
                'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=500',
                false,
                isSettled: true,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildGroupCard(
                "Friday Dinner",
                "You owe ₹50",
                'https://images.unsplash.com/photo-1559339352-11d035aa65de?w=500',
                false,
                isOwe: true,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(child: _buildAddGroupCard()),
          ],
        ),
      ],
    );
  }

  Widget _buildGroupCard(
    String title,
    String status,
    String imageUrl,
    bool isOwed, {
    bool isSettled = false,
    bool isOwe = false,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/group_details');
      },
      child: Container(
        height: 160,
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  image: DecorationImage(
                    image: NetworkImage(imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      status,
                      style: TextStyle(
                        fontSize: 12,
                        color: isSettled
                            ? Colors.grey
                            : (isOwed
                                  ? AppTheme.primary
                                  : const Color(0xFFFF6B6B)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddGroupCard() {
    return Container(
      height: 160,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white24, style: BorderStyle.none),
      ),
      child: GestureDetector(
        onTap: _showAddGroupDialog,
        child: CustomPaint(
          painter: DashedBorderPainter(),
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.white10,
                  child: Icon(Icons.add, color: Colors.white),
                ),
                SizedBox(height: 8),
                Text("New Group", style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRecentActivityList() {
    return Column(
      children: [
        CustomCard(
          padding: EdgeInsets.zero,
          child: ExpenseItem(
            icon: Icons.shopping_cart_outlined,
            iconColor: const Color(0xFF00E055),
            iconBgColor: const Color(0xFF00E055).withValues(alpha: 0.1),
            title: 'Mark added "Groceries"',
            subtitle: 'Roommates • 2h ago',
            amount: '₹42.50',
            debtStatus: 'You owe ₹14.16',
            isPositive: false,
          ),
        ),
        const SizedBox(height: 12),
        CustomCard(
          padding: EdgeInsets.zero,
          child: ExpenseItem(
            icon: Icons.restaurant_outlined,
            iconColor: const Color(0xFF4DA6FF),
            iconBgColor: const Color(0xFF4DA6FF).withValues(alpha: 0.1),
            title: 'You added "Sushi Night"',
            subtitle: 'Friday Dinner • Yesterday',
            amount: '₹120.00',
            debtStatus: 'You are owed ₹80',
            isPositive: true,
          ),
        ),
        const SizedBox(height: 12),
        CustomCard(
          padding: EdgeInsets.zero,
          child: ExpenseItem(
            icon: Icons.payments_outlined,
            iconColor: const Color(0xFFFFA500),
            iconBgColor: const Color(0xFFFFA500).withValues(alpha: 0.1),
            title: 'Sarah paid you',
            subtitle: 'Trip to Goa • 2 days ago',
            amount: '+₹50.00',
            isPositive: true,
          ),
        ),
      ],
    );
  }

  void _showAddGroupDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Create New Group"),
          content: TextField(
            autofocus: true,
            decoration: const InputDecoration(
              hintText: "Enter group name",
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Create"),
            ),
          ],
        );
      },
    );
  }
}

class DashedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = Colors.white24
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final Path path = Path();
    path.addRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        const Radius.circular(16),
      ),
    );

    Path dashPath = Path();
    double dashWidth = 5.0;
    double dashSpace = 5.0;
    double distance = 0.0;

    for (PathMetric pathMetric in path.computeMetrics()) {
      while (distance < pathMetric.length) {
        dashPath.addPath(
          pathMetric.extractPath(distance, distance + dashWidth),
          Offset.zero,
        );
        distance += dashWidth + dashSpace;
      }
    }
    canvas.drawPath(dashPath, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
