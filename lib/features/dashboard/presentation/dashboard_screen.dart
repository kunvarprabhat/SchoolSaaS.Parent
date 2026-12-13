import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_saas_parent/core/school_core/school_core.dart';

class AppDashboardScreen extends ConsumerWidget {
  final Color brandColor;
  final void Function(int moduleIndex) onOpenModule;

  const AppDashboardScreen({
    super.key,
    required this.brandColor,
    required this.onOpenModule,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(authProvider).session;
    final name = session?.fullName ?? 'User';

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [brandColor, brandColor.withValues(alpha: 0.78)],
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome, $name',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Child attendance, fees, results, chat & live transport',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.32,
          children: [
          KpiCard(label: 'Children', value: 'Linked', icon: Icons.child_care_rounded, color: brandColor, subtitle: 'Switch'),
          KpiCard(label: 'Attendance', value: 'Daily', icon: Icons.event_available_rounded, color: brandColor, subtitle: 'Status'),
          KpiCard(label: 'Fees', value: 'Payments', icon: Icons.account_balance_wallet_rounded, color: brandColor, subtitle: 'Online'),
          KpiCard(label: 'Bus Track', value: 'Live GPS', icon: Icons.directions_bus_rounded, color: brandColor, subtitle: 'Route'),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          'Modules',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        ModuleTile(title: 'Child Attendance', subtitle: 'Daily & monthly summary', icon: Icons.event_available_rounded, color: brandColor, onTap: () => onOpenModule(0)),
        ModuleTile(title: 'Fee Payment', subtitle: 'Fee status & receipts', icon: Icons.payments_rounded, color: brandColor, onTap: () => onOpenModule(1)),
        ModuleTile(title: 'Exam Results', subtitle: 'Report cards & grades', icon: Icons.emoji_events_rounded, color: brandColor, onTap: () => onOpenModule(2)),
        ModuleTile(title: 'Teacher Chat', subtitle: 'Notices & communication', icon: Icons.forum_rounded, color: brandColor, onTap: () => onOpenModule(3)),
        ModuleTile(title: 'Notifications', subtitle: 'Alerts & circulars', icon: Icons.notifications_active_rounded, color: brandColor, onTap: () => onOpenModule(4)),
        ModuleTile(title: 'Transport', subtitle: 'Live bus route tracking', icon: Icons.directions_bus_rounded, color: brandColor, onTap: () => onOpenModule(5)),
      ],
    );
  }
}
