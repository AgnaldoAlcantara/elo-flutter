import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app.dart';
import '../../data/providers.dart';
import '../auth/login_page.dart';

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  bool _leaving = false;
  Future<void> _logout() async {
    if (_leaving) return;
    setState(() => _leaving = true);
    try {
      await ref.read(syncServiceProvider).syncNow();
      await ref.read(syncServiceProvider).refreshCounts();
      final snapshot = ref.read(syncServiceProvider).state.value;
      final pending = await ref.read(databaseProvider).countPending();
      final rejected = await ref.read(databaseProvider).countRejected();

      if (snapshot.syncing || pending > 0 || rejected > 0) {
        if (!mounted) return;
        final message = rejected > 0
            ? 'Não é possível sair: existem $rejected registro(s) rejeitado(s). Corrija-os antes de sair.'
            : 'Não é possível sair: ainda existem $pending registro(s) aguardando sincronização. Conecte-se à internet e tente novamente.';
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
            duration: const Duration(seconds: 5),
          ),
        );
        return;
      }

      await ref.read(syncServiceProvider).stop();
      await ref.read(catalogSyncServiceProvider).stop();
      await ref.read(authServiceProvider).logout();
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute<void>(builder: (_) => const LoginPage()),
        (_) => false,
      );
    } finally {
      if (mounted) setState(() => _leaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final userAsync = ref.watch(currentUserProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Configurações',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          userAsync.when(
            loading: () => const Card(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator()),
              ),
            ),
            error: (error, stack) => const Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text('Não foi possível carregar os dados do usuário.'),
              ),
            ),
            data: (user) => _profileCard(
              user?['nome']?.toString() ?? 'Usuário autenticado',
              user?['email']?.toString() ?? 'E-mail não disponível',
              user?['telefone']?.toString() ?? '',
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: ListTile(
              leading: const Icon(Icons.groups_outlined),
              title: const Text('Equipe'),
              subtitle: const Text('Vinculada à conta do agente'),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.location_city_outlined),
              title: const Text('Município'),
              subtitle: const Text('Município vinculado à conta do agente'),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.logout, color: Colors.redAccent),
              title: const Text('Sair da conta'),
              subtitle: const Text(
                'Só será permitido depois de sincronizar todos os registros.',
              ),
              trailing: _leaving
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : null,
              onTap: _leaving ? null : _logout,
            ),
          ),
        ],
      ),
    );
  }

  Widget _profileCard(String name, String email, String phone) => Card(
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 34,
            backgroundColor: Color(0xFFE4F6F3),
            child: Icon(
              Icons.person_outline,
              size: 36,
              color: EloDengueApp.teal,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: EloDengueApp.navy,
            ),
          ),
          const SizedBox(height: 4),
          Text(email, style: const TextStyle(color: Color(0xFF71818A))),
          if (phone.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(phone, style: const TextStyle(color: Color(0xFF71818A))),
          ],
        ],
      ),
    ),
  );
}
