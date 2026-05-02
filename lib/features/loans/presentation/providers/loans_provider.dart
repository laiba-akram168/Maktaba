import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../data/models/loan_model.dart';

final loansBoxProvider = Provider<Box<LoanModel>>((ref) => Hive.box<LoanModel>('loans'));

final loansProvider = Provider<List<LoanModel>>((ref) {
  final box = ref.watch(loansBoxProvider);
  return box.values.toList()..sort((a, b) => b.lentDate.compareTo(a.lentDate));
});

class LoansNotifier extends Notifier<void> {
  @override
  void build() {}

  Box<LoanModel> get _box => Hive.box<LoanModel>('loans');

  Future<void> addLoan(LoanModel loan) async {
    await _box.put(loan.id, loan);
  }

  Future<void> markAsReturned(String id) async {
    final loan = _box.get(id);
    if (loan == null) return;
    loan.isReturned = true;
    loan.returnedDate = DateTime.now();
    await loan.save();
  }

  Future<void> deleteLoan(String id) async {
    await _box.delete(id);
  }
}

final loansNotifierProvider = NotifierProvider<LoansNotifier, void>(LoansNotifier.new);
