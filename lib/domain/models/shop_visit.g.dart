// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shop_visit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ShopVisit _$ShopVisitFromJson(Map<String, dynamic> json) => _ShopVisit(
  id: json['id'] as String,
  shopName: json['shopName'] as String,
  outcome: $enumDecode(_$VisitOutcomeEnumMap, json['outcome']),
  note: json['note'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  syncStatus: json['syncStatus'] == null
      ? SyncStatus.pending
      : _syncStatusFromJson(json['syncStatus'] as String),
  retryCount: (json['retryCount'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$ShopVisitToJson(_ShopVisit instance) =>
    <String, dynamic>{
      'id': instance.id,
      'shopName': instance.shopName,
      'outcome': _$VisitOutcomeEnumMap[instance.outcome]!,
      'note': instance.note,
      'createdAt': instance.createdAt.toIso8601String(),
      'syncStatus': _$SyncStatusEnumMap[instance.syncStatus]!,
      'retryCount': instance.retryCount,
    };

const _$VisitOutcomeEnumMap = {
  VisitOutcome.orderPlaced: 'orderPlaced',
  VisitOutcome.followUp: 'followUp',
  VisitOutcome.shopClosed: 'shopClosed',
  VisitOutcome.notInterested: 'notInterested',
};

const _$SyncStatusEnumMap = {
  SyncStatus.pending: 'pending',
  SyncStatus.syncing: 'syncing',
  SyncStatus.synced: 'synced',
  SyncStatus.failed: 'failed',
};
