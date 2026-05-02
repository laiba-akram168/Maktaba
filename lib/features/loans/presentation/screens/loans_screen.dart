import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../providers/loans_provider.dart';
import '../../data/models/loan_model.dart';

class LoansScreen extends ConsumerWidget {
  const LoansScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loans = ref.watch(loansProvider);
    final activeLoans = loans.where((l) => !l.isReturned).toList();
    final returnedCount = loans.where((l) => l.isReturned).length;

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text(
          'Loan Tracker',
          style: TextStyle(fontFamily: 'Amiri', fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildSummaryCard(activeLoans.length, returnedCount),
          const SizedBox(height: 32),
          const Text(
            'Active Loans',
            style: TextStyle(
              fontFamily: 'Amiri',
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 16),
          if (activeLoans.isEmpty)
            _buildEmptyState()
          else
            ...activeLoans.map((loan) => _buildLoanItem(context, ref, loan)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.gold,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildSummaryCard(int active, int returned) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.ink,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Text(
            'Total Books Loaned',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 8),
          Text(
            '${active + returned}',
            style: const TextStyle(
              fontFamily: 'Amiri',
              fontSize: 48,
              fontWeight: FontWeight.w700,
              color: AppColors.gold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStat('Active', '$active', AppColors.sage),
              _buildStat('Returned', '$returned', Colors.white70),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStat(String label, String value, Color color) {
    return Column(
      children: [
        Text(value,
            style: TextStyle(
                fontSize: 20, fontWeight: FontWeight.bold, color: color)),
        Text(label,
            style: const TextStyle(color: Colors.white60, fontSize: 12)),
      ],
    );
  }

  Widget _buildLoanItem(
    BuildContext context,
    WidgetRef ref,
    LoanModel loan,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border, width: 0.5),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 70,
            decoration: BoxDecoration(
              color: loan.guiltColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.book, color: loan.guiltColor),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  loan.bookTitle,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, color: AppColors.ink),
                ),
                Text('Lent to ${loan.lentTo}',
                    style:
                        const TextStyle(color: AppColors.muted, fontSize: 12)),
                const SizedBox(height: 8),
                Text(
                  '${loan.daysSinceLent} days since lent • ${loan.guiltLabel}',
                  style: TextStyle(
                    color: loan.guiltColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          PopupMenuButton(
            icon: const Icon(Icons.more_vert, color: AppColors.muted),
            itemBuilder: (ctx) => [
              const PopupMenuItem(
                  value: 'return', child: Text('Mark as Returned')),
              const PopupMenuItem(value: 'delete', child: Text('Delete Record')),
            ],
            onSelected: (val) {
              if (val == 'return') {
                ref
                    .read(loansNotifierProvider.notifier)
                    .markAsReturned(loan.id);
              } else if (val == 'delete') {
                ref.read(loansNotifierProvider.notifier).deleteLoan(loan.id);
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        children: [
          const SizedBox(height: 40),
          Icon(Icons.handshake_outlined,
              size: 64, color: AppColors.muted.withOpacity(0.3)),
          const SizedBox(height: 16),
          const Text(
            'No active loans',
            style:
                TextStyle(color: AppColors.muted, fontWeight: FontWeight.bold),
          ),
          const Text(
            'Lend books to friends and track them here.',
            style: TextStyle(color: AppColors.muted, fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
