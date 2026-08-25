/// Mirrors `SubscriptionStatus` on the API — integer-serialized.
enum SubscriptionStatus {
  upcoming,
  paid,
  overdue;

  factory SubscriptionStatus.fromJson(int value) => SubscriptionStatus.values[value];

  int toJson() => index;
}
