import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';
import '../../data/models/loan_model.dart';

const _uuid = Uuid();

final loanBoxProvider =
    Provider<Box<LoanModel>>((ref) => Hive.box<LoanModel>('loans'));

final loansProvider = Provider<List<LoanModel>>((ref) {
  final box = ref.watch(loanBoxProvider);
  final active = box.values.where((l) => !l.isReturned).toList();
  active.sort(
      (a, b) => b.guiltLevel.compareTo(a.guiltLevel)); // most guilty first
  return active;
});

final returnedLoansProvider = Provider<List<LoanModel>>((ref) {
  final box = ref.watch(loanBoxProvider);
  return box.values.where((l) => l.isReturned).toList();
});

class LoansNotifier extends Notifier<void> {
  @override
  void build() {}

  Box<LoanModel> get _box => Hive.box<LoanModel>('loans');

  Future<void> addLoan(
      {required String bookTitle,
      required String lentTo,
      String? phone}) async {
    final loan = LoanModel(
      id: _uuid.v4(),
      bookTitle: bookTitle,
      lentTo: lentTo,
      lentDate: DateTime.now(),
      phoneNumber: phone,
    );
    await _box.put(loan.id, loan);
  }

  Future<void> markReturned(String loanId) async {
    final loan = _box.get(loanId);
    if (loan == null) return;
    loan.isReturned = true;
    loan.returnedDate = DateTime.now();
    await loan.save();
  }

  Future<void> deleteLoan(String loanId) async => _box.delete(loanId);
}

final loansNotifierProvider =
    NotifierProvider<LoansNotifier, void>(LoansNotifier.new);
