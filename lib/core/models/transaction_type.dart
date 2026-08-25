/// Mirrors `TransactionTypes` on the API. Confirmed live that the API
/// serializes enums as their integer ordinal (e.g. `"transactionType": 1`
/// for Expense), not as a string — so index order here must match the
/// server exactly: Income=0, Expense=1, Saving=2.
enum TransactionType {
  income,
  expense,
  saving;

  factory TransactionType.fromJson(int value) => TransactionType.values[value];

  int toJson() => index;
}
