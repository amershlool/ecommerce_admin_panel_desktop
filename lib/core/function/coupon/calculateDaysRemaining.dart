int calculateDaysRemaining(DateTime expireDate) {
  final now = DateTime.now();
  final difference = expireDate.difference(now);
  return difference.inDays;
}
