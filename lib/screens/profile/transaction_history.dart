// ignore_for_file: prefer_typing_uninitialized_variables

import 'package:flutter/material.dart';
import 'package:rummy/repository/transactions.dart';

class TransactionHistory extends StatefulWidget {
  const TransactionHistory({super.key});

  @override
  State<TransactionHistory> createState() => _TransactionHistoryState();
}

class _TransactionHistoryState extends State<TransactionHistory> {
  var transactions;

  @override
  void initState() {
    transactions = TransactionsRepo().getTransactions();
    setState(() {});
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            filters(),
            Padding(
              padding: const EdgeInsets.all(4.0),
              child: Container(
                height: 200,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.black26,
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('Transaction Details List'),
                    ),
                    Expanded(
                      child: false == true
                          ? ListView.builder(
                              itemCount: transactions.length,
                              itemBuilder: (context, index) {
                                return const TransactionDetailCard();
                              },
                            )
                          : const Center(
                              child: Text('No history Available'),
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

  Row filters() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        const Text('Select'),
        PopupMenuButton<String>(
          position: PopupMenuPosition.under,
          itemBuilder: (context) {
            return [
              const PopupMenuItem(
                value: 'All Games',
                child: Text('All Games'),
              ),
            ];
          },
          child: Container(
            height: 40,
            width: 150,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black26),
              borderRadius: BorderRadius.circular(3),
            ),
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('All Games'),
                  Icon(Icons.arrow_drop_down_outlined),
                ],
              ),
            ),
          ),
        ),
        PopupMenuButton<String>(
          position: PopupMenuPosition.under,
          child: Container(
            height: 40,
            width: 150,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black26),
              borderRadius: BorderRadius.circular(3),
            ),
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('All Transactions'),
                  Icon(Icons.arrow_drop_down_outlined),
                ],
              ),
            ),
          ),
          itemBuilder: (context) {
            return [
              const PopupMenuItem(
                value: 'All Transactions',
                child: Text('All Transactions'),
              ),
              const PopupMenuItem(
                value: 'All Deposits And Withdrawl',
                child: Text('All Deposits And Withdrawl'),
              ),
              const PopupMenuItem(
                value: 'Game Transactions',
                child: Text('Game Transactions'),
              ),
              const PopupMenuItem(
                value: 'Bonuses',
                child: Text('Bonuses'),
              ),
              const PopupMenuItem(
                value: 'Other Transactions',
                child: Text('Other Transactions'),
              ),
              const PopupMenuItem(
                value: 'TDS',
                child: Text('TDS'),
              ),
            ];
          },
        ),
      ],
    );
  }
}

class TransactionDetailCard extends StatelessWidget {
  const TransactionDetailCard({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(2),
        ),
        child: Column(
          children: [
            Container(
              color: const Color.fromARGB(255, 186, 185, 185),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Transaction Id: 7126254',
                      style: TextStyle(
                        color: Colors.black54,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Image.asset(
                      'assets/logo without background.png',
                      height: 20,
                    ),
                  ],
                ),
              ),
            ),
            Row(
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(Icons.calendar_month),
                          Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Date\n27-01-2022',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(Icons.details),
                          Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Details\nGame type pool\nTable Id: 7354',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      const Text(
                        'Txn. Amount',
                        style: TextStyle(
                          color: Colors.black54,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        'Rs. -100',
                        style: TextStyle(
                          color: Colors.red.shade900,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
