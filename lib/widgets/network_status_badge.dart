import 'package:flutter/material.dart';

import '../data/network_status_service.dart';

class NetworkStatusBadge extends StatelessWidget {
  const NetworkStatusBadge({super.key});

  @override
  Widget build(BuildContext context) => StreamBuilder<bool>(
    stream: NetworkStatusService.instance.changes,
    builder: (context, snapshot) {
      final available = snapshot.data;
      final color = available == null
          ? const Color(0xFF73838A)
          : available
          ? const Color(0xFF16805D)
          : const Color(0xFFBA4B43);
      final label = available == null
          ? 'Verificando internet'
          : available
          ? 'Internet detectada'
          : 'Internet indisponível';
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: color.withValues(alpha: .1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              available == true
                  ? Icons.wifi_rounded
                  : available == false
                  ? Icons.wifi_off_rounded
                  : Icons.sync,
              size: 15,
              color: color,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      );
    },
  );
}
