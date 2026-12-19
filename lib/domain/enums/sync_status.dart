/// Sync lifecycle state for a locally persisted [ShopVisit].
///
/// Any record persisted as [syncing] before an app force-kill or crash is
/// automatically reset to [pending] when deserialized on cold start.
enum SyncStatus {
  /// Saved locally and waiting for an upload attempt.
  pending,

  /// Currently in flight to the remote API.
  syncing,

  /// Confirmed uploaded to the remote API.
  synced,

  /// Last upload attempt failed and can be retried manually or on reconnect.
  failed,
}
