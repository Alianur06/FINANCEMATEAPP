import 'package:flutter/material.dart';
import '../widgets/atm_card.dart';
import '../widgets/transaction_item.dart';
import '../models/transaction.dart';
import '../widgets/grid_menu_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = [
      TransactionModel('Coffee Shop', '-Rp35.000', 'Food'),
      TransactionModel('Grab Ride', '-Rp25.000', 'Travel'),
      TransactionModel('Gym Membership', '-Rp150.000', 'Health'),
      TransactionModel('Movie Ticket', '-Rp60.000', 'Event'),
      TransactionModel('Salary', '+Rp5.000.000', 'Income'),
    ];

    return Scaffold(
      extendBody: true,
      backgroundColor: const Color(0xFFFDF3F8), // 💗 Latar belakang pink lembut
      appBar: AppBar(
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFE0AFFF), Color(0xFFFFB6D9)], // 💜💗 gradasi ungu ke pink
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        centerTitle: true,
        title: const Text(
          'Finance Mate 💸',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 22,
            letterSpacing: 1,
            color: Colors.white,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== My Cards =====
            const Text(
              'My Cards',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4B164C), // 💜 Ungu tua elegan
              ),
            ),
            const SizedBox(height: 12),

            SizedBox(
              height: 200,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  AtmCard(
                    bankName: 'Bank BRI',
                    cardNumber: '**** 2345',
                    balance: 'Rp20.500.000',
                    color1: Color(0xFFE0AFFF),
                    color2: Color(0xFFFFB6D9),
                  ),
                  AtmCard(
                    bankName: 'Bank BCA',
                    cardNumber: '**** 8765',
                    balance: 'Rp3.500.000',
                    color1: Color(0xFFDAB6FC),
                    color2: Color(0xFFFCC2D7),
                  ),
                  AtmCard(
                    bankName: 'Bank BJB',
                    cardNumber: '**** 8743',
                    balance: 'Rp4.500.000',
                    color1: Color(0xFFB185DB),
                    color2: Color(0xFFF4A9C4),
                  ),
                  AtmCard(
                    bankName: 'Bank Mandiri',
                    cardNumber: '**** 4321',
                    balance: 'Rp6.400.000',
                    color1: Color(0xFFCFA2E6),
                    color2: Color(0xFFFFD1DC),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // ===== Quick Access =====
            const Text(
              'Quick Access',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4B164C),
              ),
            ),
            const SizedBox(height: 12),

            SizedBox(
              height: 130,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: const [
                    SizedBox(width: 8),
                    GridMenuItem(
                      imagePath: 'assets/images/Health.jpeg',
                      label: 'Health 💊',
                      color: Color(0xFFFFD1DC), // 💗
                    ),
                    SizedBox(width: 12),
                    GridMenuItem(
                      imagePath: 'assets/images/Trevel.jpeg',
                      label: 'Travel ✈️',
                      color: Color(0xFFE0AFFF), // 💜
                    ),
                    SizedBox(width: 12),
                    GridMenuItem(
                      imagePath: 'assets/images/Food.jpeg',
                      label: 'Food 🍔',
                      color: Color(0xFFFCC2D7), // 💕
                    ),
                    SizedBox(width: 12),
                    GridMenuItem(
                      imagePath: 'assets/images/Event.jpeg',
                      label: 'Event 🎟️',
                      color: Color(0xFFDAB6FC), // 💜
                    ),
                    SizedBox(width: 8),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 28),

            // ===== Recent Transactions =====
            const Text(
              'Recent Transactions',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4B164C),
              ),
            ),
            const SizedBox(height: 8),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                return TransactionItem(transaction: transactions[index]);
              },
            ),
          ],
        ),
      ),
    );
  }
}
