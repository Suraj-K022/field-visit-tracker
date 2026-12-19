/// Outcome recorded by a field agent after visiting a retail shop.
enum VisitOutcome {
  orderPlaced('Order Placed'),
  followUp('Follow-up Needed'),
  shopClosed('Shop Closed'),
  notInterested('Not Interested');

  /// Human-readable label shown in the UI dropdown and visit card.
  final String label;

  const VisitOutcome(this.label);
}
