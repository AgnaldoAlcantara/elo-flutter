import 'dart:async';

import 'package:flutter/widgets.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/property.dart';
import '../models/catalog_street.dart';
import 'auth_service.dart';
import 'catalog_sync_service.dart';
import 'local_database.dart';
import 'network_status_service.dart';
import 'sync_service.dart';

final authServiceProvider = Provider<AuthService>(
  (ref) => AuthService.instance,
);
final databaseProvider = Provider<LocalDatabase>(
  (ref) => LocalDatabase.instance,
);
final networkServiceProvider = Provider<NetworkStatusService>(
  (ref) => NetworkStatusService.instance,
);

final syncServiceProvider = Provider<SyncService>((ref) {
  final service = SyncService.instance;
  service.start();
  ref.onDispose(service.stop);
  return service;
});

final catalogSyncServiceProvider = Provider<CatalogSyncService>((ref) {
  final service = CatalogSyncService.instance;
  service.start();
  ref.onDispose(service.stop);
  return service;
});

final syncSnapshotProvider = StreamProvider<SyncSnapshot>((ref) {
  final service = ref.watch(syncServiceProvider);
  late final StreamController<SyncSnapshot> controller;
  void publish() => controller.add(service.state.value);
  controller = StreamController<SyncSnapshot>(
    onListen: () {
      service.state.addListener(publish);
      controller.add(service.state.value);
    },
    onCancel: () => service.state.removeListener(publish),
  );
  ref.onDispose(controller.close);
  return controller.stream;
});

final catalogSyncStatusProvider = StreamProvider<CatalogSyncStatus>((ref) {
  final service = ref.watch(catalogSyncServiceProvider);
  late final StreamController<CatalogSyncStatus> controller;
  void publish() => controller.add(service.state.value);
  controller = StreamController<CatalogSyncStatus>(
    onListen: () {
      service.state.addListener(publish);
      controller.add(service.state.value);
    },
    onCancel: () => service.state.removeListener(publish),
  );
  ref.onDispose(controller.close);
  return controller.stream;
});

final networkStatusProvider = StreamProvider<bool>((ref) {
  final service = ref.watch(networkServiceProvider);
  return service.changes;
});

final currentUserProvider = FutureProvider<Map<String, dynamic>?>((ref) async {
  final auth = ref.watch(authServiceProvider);
  final cached = await auth.user;
  try {
    return await auth.fetchCurrentUser();
  } catch (_) {
    return cached;
  }
});

final sessionAvailableProvider = FutureProvider<bool>((ref) {
  return ref.watch(authServiceProvider).hasSession;
});

final catalogInfoProvider = FutureProvider<CatalogInfo>((ref) {
  return ref.watch(catalogSyncServiceProvider).info();
});

final propertiesProvider = FutureProvider<List<Property>>((ref) {
  return ref.watch(databaseProvider).getProperties();
});

final visitsProvider = FutureProvider<List<Map<String, Object?>>>((ref) {
  return ref.watch(databaseProvider).getAllVisits();
});

final visitHistoryProvider =
    FutureProvider.family<List<Map<String, Object?>>, int>((ref, propertyId) {
      return ref.watch(databaseProvider).getVisitHistory(propertyId);
    });

final propertyCountProvider = FutureProvider<int>((ref) {
  return ref.watch(databaseProvider).countProperties();
});

final visitCountThisMonthProvider = FutureProvider<int>((ref) {
  return ref.watch(databaseProvider).countVisitsThisMonth();
});

final pendingCountProvider = FutureProvider<int>((ref) {
  return ref.watch(databaseProvider).countPending();
});

final rejectedCountProvider = FutureProvider<int>((ref) {
  return ref.watch(databaseProvider).countRejected();
});

class AppServicesBootstrap extends ConsumerWidget {
  const AppServicesBootstrap({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(syncServiceProvider);
    ref.watch(catalogSyncServiceProvider);
    return child;
  }
}
