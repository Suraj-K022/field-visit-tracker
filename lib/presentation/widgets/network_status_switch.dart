import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/visit_provider.dart';

/// Compact AppBar pill toggle for simulating Online / Offline connectivity.
class NetworkStatusSwitch extends StatelessWidget {
  const NetworkStatusSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    // Select only `isOnline` to avoid rebuilding on unrelated list changes.
    final isOnline = context.select<VisitProvider, bool>((p) => p.isOnline);
    final accent = isOnline ? Colors.green.shade700 : Colors.red.shade700;

    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Material(
        color: isOnline ? Colors.green.shade50 : Colors.red.shade50,
        shape: StadiumBorder(
          side: BorderSide(
            color: isOnline ? Colors.green.shade200 : Colors.red.shade200,
          ),
        ),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: () =>
              context.read<VisitProvider>().toggleOnlineStatus(!isOnline),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isOnline ? Icons.wifi_rounded : Icons.wifi_off_rounded,
                  size: 16,
                  color: accent,
                ),
                const SizedBox(width: 6),
                Text(
                  isOnline ? 'Online' : 'Offline',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: accent,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
