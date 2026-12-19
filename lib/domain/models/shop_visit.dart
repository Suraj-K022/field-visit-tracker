import 'dart:convert';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../enums/sync_status.dart';
import '../enums/visit_outcome.dart';

part 'shop_visit.freezed.dart';
part 'shop_visit.g.dart';

/// Resets any in-flight `syncing` record persisted before a crash or
/// force-kill back to `pending` so it gets retried cleanly on cold start.
SyncStatus _syncStatusFromJson(String value) {
  final parsed = SyncStatus.values.byName(value);
  return parsed == SyncStatus.syncing ? SyncStatus.pending : parsed;
}

/// Immutable record representing a single field agent visit to a retail shop.
@freezed
abstract class ShopVisit with _$ShopVisit {
  const ShopVisit._();

  const factory ShopVisit({
    /// Client-generated UUID v4 used as an idempotency key on remote retries.
    required String id,
    required String shopName,
    required VisitOutcome outcome,
    required String note,
    required DateTime createdAt,
    @JsonKey(fromJson: _syncStatusFromJson)
    @Default(SyncStatus.pending)
    SyncStatus syncStatus,

    /// Number of failed upload attempts recorded for this visit.
    @Default(0) int retryCount,
  }) = _ShopVisit;

  factory ShopVisit.fromJson(Map<String, dynamic> json) =>
      _$ShopVisitFromJson(json);

  /// Serializes this visit as a JSON string for local key-value storage.
  String toJsonString() => jsonEncode(toJson());

  /// Deserializes a visit from a JSON string stored locally.
  factory ShopVisit.fromJsonString(String source) =>
      ShopVisit.fromJson(jsonDecode(source) as Map<String, dynamic>);
}
