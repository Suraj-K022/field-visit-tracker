import 'dart:async';

import '../../domain/models/shop_visit.dart';

/// Thrown when an upload is attempted while simulated connectivity is offline.
class NetworkUnavailableException implements Exception {
  final String message;

  NetworkUnavailableException([
    this.message = 'Device is offline or signal dropped',
  ]);

  @override
  String toString() => 'NetworkUnavailableException: $message';
}

/// Contract for uploading shop visits to the remote backend.
abstract class VisitRemoteApi {
  bool get isOnline;
  set isOnline(bool value);
  Future<void> syncVisit(ShopVisit visit);
}

/// In-memory fake API simulating network latency, offline drops, and
/// idempotent upserts keyed by the client-generated visit UUID.
class FakeVisitRemoteApi implements VisitRemoteApi {
  @override
  bool isOnline;

  final Duration simulatedLatency;
  final Set<String> _serverReceivedIds = {};

  FakeVisitRemoteApi({
    this.isOnline = true,
    this.simulatedLatency = const Duration(milliseconds: 700),
  });

  /// Exposed for tests to verify duplicate retries are deduplicated server-side.
  Set<String> get serverReceivedIds => Set.unmodifiable(_serverReceivedIds);

  @override
  Future<void> syncVisit(ShopVisit visit) async {
    if (simulatedLatency > Duration.zero) {
      await Future<void>.delayed(simulatedLatency);
    }
    if (!isOnline) {
      throw NetworkUnavailableException();
    }
    // Using a Set keyed by visit UUID models an idempotent server upsert.
    _serverReceivedIds.add(visit.id);
  }
}
