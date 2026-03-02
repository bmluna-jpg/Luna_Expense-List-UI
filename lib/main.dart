import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// ================= APP =================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Expense List UI',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ExpenseListScreen(),
    );
  }
}

/// ================= MODEL =================
class Expense {
  final String title;
  final double amount;
  final String date;

  Expense({
    required this.title,
    required this.amount,
    required this.date,
  });
}

/// ================= EXPENSE LIST SCREEN =================
class ExpenseListScreen extends StatefulWidget {
  const ExpenseListScreen({super.key});

  @override
  State<ExpenseListScreen> createState() => _ExpenseListScreenState();
}

class _ExpenseListScreenState extends State<ExpenseListScreen> {
  List<Expense> expenses = [
    Expense(title: "Groceries", amount: 150, date: "Mar 01"),
    Expense(title: "Transport", amount: 60, date: "Mar 02"),
    Expense(title: "Coffee", amount: 50, date: "Mar 03"),
    Expense(title: "Snacks", amount: 80, date: "Mar 04"),
    Expense(title: "Books", amount: 200, date: "Mar 05"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Expense List")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: expenses.isEmpty
            ? EmptyStateWidget()
            : ListView.separated(
                itemCount: expenses.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final expense = expenses[index];
                  return ExpenseItem(expense: expense);
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // For demo, just clear the list to show empty state
          setState(() {
            expenses.clear();
          });
        },
        child: const Icon(Icons.remove),
        tooltip: "Clear list (demo empty state)",
      ),
    );
  }
}

/// ================= EXPENSE ITEM =================
class ExpenseItem extends StatelessWidget {
  final Expense expense;

  const ExpenseItem({super.key, required this.expense});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          child: Text(expense.date.split(' ').last),
        ),
        title: Text(expense.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(expense.date),
        trailing: Text("₱${expense.amount.toStringAsFixed(2)}"),
      ),
    );
  }
}

/// ================= EMPTY STATE =================
class EmptyStateWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.list_alt, size: 80, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            "No expenses yet",
            style: TextStyle(fontSize: 20, color: Colors.grey),
          ),
          SizedBox(height: 8),
          Text(
            "Tap + to add one",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}