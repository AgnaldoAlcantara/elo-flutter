import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app.dart';
import '../../data/providers.dart';
import '../../data/sync_service.dart';
import '../../widgets/network_status_badge.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({
    super.key,
    required this.onOpenProperties,
    required this.onOpenHistory,
  });
  final VoidCallback onOpenProperties;
  final VoidCallback onOpenHistory;
  @override
  ConsumerState<HomePage> createState() => HomePageState();
}

class HomePageState extends ConsumerState<HomePage> {
  Future<void> reload() async {
    ref.invalidate(currentUserProvider);
    ref.invalidate(visitCountThisMonthProvider);
    await ref.read(syncServiceProvider).refreshCounts();
    ref.invalidate(syncSnapshotProvider);
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider).valueOrNull;
    final userName = (user?['nome']?.toString().trim().isNotEmpty == true)
        ? user!['nome'].toString().trim().split(' ').first
        : 'agente';
    final visitsAsync = ref.watch(visitCountThisMonthProvider);
    final syncAsync = ref.watch(syncSnapshotProvider);
    final sync = syncAsync.valueOrNull ?? const SyncSnapshot();
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: reload,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(22, 22, 22, 30),
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Elo Dengue',
                          style: TextStyle(
                            fontSize: 17,
                            color: Color(0xFF3D6975),
                          ),
                        ),
                        const SizedBox(height: 9),
                        Text(
                          'Bom dia, $userName',
                          style: const TextStyle(
                            fontSize: 26,
                            height: 1.1,
                            fontWeight: FontWeight.w800,
                            color: EloDengueApp.navy,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const CircleAvatar(
                    radius: 25,
                    backgroundColor: EloDengueApp.navy,
                    child: Icon(
                      Icons.person_outline,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const NetworkStatusBadge(),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: EloDengueApp.navy,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x22354F58),
                      blurRadius: 20,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Visitas do mês',
                      style: TextStyle(
                        color: Color(0xFFBDEAE4),
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${visitsAsync.valueOrNull ?? 0}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 56,
                            height: 1,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Padding(
                          padding: EdgeInsets.only(bottom: 7),
                          child: Text(
                            'realizadas',
                            style: TextStyle(
                              color: Color(0xFFBDEAE4),
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            sync.pending == 0 && !sync.syncing
                                ? Icons.cloud_done_outlined
                                : Icons.sync,
                            color: EloDengueApp.teal,
                          ),
                          const SizedBox(width: 9),
                          const Text(
                            'Sincronização',
                            style: TextStyle(
                              color: Color(0xFF3D6975),
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${sync.pending}',
                        style: const TextStyle(
                          color: EloDengueApp.navy,
                          fontSize: 36,
                          height: 1,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        sync.syncing
                            ? 'Enviando registros…'
                            : sync.pending == 0
                            ? 'Tudo sincronizado'
                            : 'Aguardando envio automático • salvos no aparelho',
                        style: const TextStyle(color: Color(0xFF60747D)),
                      ),
                      if (sync.rejected > 0) ...[
                        const SizedBox(height: 6),
                        Text(
                          '${sync.rejected} registro(s) recusado(s) pelo servidor',
                          style: const TextStyle(
                            color: Color(0xFFBA4B43),
                            fontSize: 12,
                          ),
                        ),
                      ],
                      if (syncAsync.isLoading) const LinearProgressIndicator(),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: widget.onOpenProperties,
                  icon: const Icon(Icons.search, size: 25),
                  label: const Text('Buscar imóvel'),
                  style: FilledButton.styleFrom(
                    backgroundColor: EloDengueApp.navy,
                    padding: const EdgeInsets.symmetric(vertical: 19),
                    textStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: ListTile(
                  minVerticalPadding: 10,
                  onTap: widget.onOpenHistory,
                  leading: const Icon(
                    Icons.access_time,
                    color: EloDengueApp.teal,
                    size: 25,
                  ),
                  title: const Text(
                    'Histórico',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                    color: EloDengueApp.navy,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Você pode registrar visitas offline. Elas serão enviadas quando a conexão com a API estiver pronta.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.4,
                  color: Color(0xFF71818A),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
