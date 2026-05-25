import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/transaction_provider.dart';
import '../../utils/app_utils.dart';
import '../../widgets/transaction_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final provider = context.watch<TransactionProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Olá, ${auth.user?.name ?? ''}! 👋',
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const Text('Aqui está seu resumo do mês',
                          style: TextStyle(color: Colors.grey, fontSize: 13)),
                    ],
                  ),
                  const Icon(Icons.account_balance_wallet, color: Color(0xFF2563EB), size: 32),
                ],
              ),
              const SizedBox(height: 24),

              // Saldo principal
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2563EB), Color(0xFF1D4ED8)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Saldo do Mês', style: TextStyle(color: Colors.white70, fontSize: 13)),
                    const SizedBox(height: 6),
                    Text(
                      AppUtils.formatCurrency(provider.monthBalance),
                      style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Cards receita / despesa
              Row(
                children: [
                  Expanded(
                    child: SummaryCard(
                      label: 'Receitas',
                      value: provider.monthIncome,
                      color: const Color(0xFF16A34A),
                      icon: Icons.arrow_downward,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SummaryCard(
                      label: 'Despesas',
                      value: provider.monthExpense,
                      color: const Color(0xFFDC2626),
                      icon: Icons.arrow_upward,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Últimas transações
              const Text('Últimas transações',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),

              if (provider.transactions.isEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 32),
                    child: Column(
                      children: [
                        Icon(Icons.receipt_long, color: Colors.grey[300], size: 48),
                        const SizedBox(height: 10),
                        Text('Nenhuma transação ainda', style: TextStyle(color: Colors.grey[400])),
                      ],
                    ),
                  ),
                )
              else
                ...provider.transactions.take(5).map((t) => TransactionCard(
                      transaction: t,
                      onDelete: () => provider.remove(t.id),
                    )),
            ],
          ),
        ),
      ),
    );
  }
}
