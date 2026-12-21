
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/backend_provider.dart';
import '../providers/battery_soc_provider.dart';
import '../providers/sync_provider.dart';
import 'appliance_screen.dart';
import 'battery.dart';
import 'bills.dart';
import 'outages.dart';
import 'reminders_screen.dart';
import 'login.dart';
import 'inverter_monitoring_screen.dart';

const Color primaryGreen = Color(0xFF238B50);
const Color darkGreen = Color(0xFF14532D);
const Color backgroundColor = Color(0xFFF5F8F3);

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Restore and update estimated SOC throughout the authenticated app session.
    ref.watch(batterySocProvider);

    // Keep inverter monitoring alongside the existing dashboard tools.
    final items =
        <({IconData icon, String title, String subtitle, Widget screen})>[
      (
        icon: Icons.battery_charging_full,
        title: 'Battery Status',
        subtitle: 'Battery and estimated runtime',
        screen: const BatteryScreen(),
      ),
      (
        icon: Icons.solar_power,
        title: 'Inverter Monitoring',
        subtitle: 'Live inverter data and history',
        screen: const InverterMonitoringScreen(),
      ),
      (
        icon: Icons.electrical_services,
        title: 'Appliances',
        subtitle: 'Manage appliances and active load',
        screen: const ApplianceScreen(),
      ),
      (
        icon: Icons.receipt_long,
        title: 'Electricity Bills',
        subtitle: 'Calculate and track bills',
        screen: const BillsScreen(),
      ),
      (
        icon: Icons.power_off,
        title: 'Power Outages',
        subtitle: 'Track power interruptions',
        screen: const OutagesScreen(),
      ),
      (
        icon: Icons.notifications_active_outlined,
        title: 'Reminders',
        subtitle: 'Manage your reminders',
        screen: const RemindersScreen(),
      ),
    ];

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        titleSpacing: 24,
        title: Row(
          children: [
            const Icon(
              Icons.solar_power,
              color: primaryGreen,
              size: 30,
            ),
            const SizedBox(width: 10),
            const Text(
              'Solar Sense',
              style: TextStyle(
                color: darkGreen,
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Sync',
            onPressed: () async {
              try {
                await ref.read(syncProvider.future);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Sync completed successfully.'),
                      backgroundColor: primaryGreen,
                    ),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Sync failed: $e')),
                  );
                }
              }
            },
            icon: const Icon(Icons.sync, color: primaryGreen),
          ),
          IconButton(
            tooltip: 'Logout',
            onPressed: () async {
              try {
                final b = await ref.read(pocketBaseProvider.future);
                await b.logout();

                if (context.mounted) {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LoginScreen(),
                    ),
                    (_) => false,
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Logout failed: $e')),
                  );
                }
              }
            },
            icon: const Icon(Icons.logout, color: darkGreen),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 850;
          final columns = constraints.maxWidth >= 1150 ? 3 : 2;

          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [primaryGreen, darkGreen],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'WELCOME TO SOLAR SENSE',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                              letterSpacing: 1.5,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Manage Your Energy Smarter',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 27,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Monitor your battery, appliances and electricity usage in one place.',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.85),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (isWide) ...[
                      const SizedBox(width: 20),
                      const Icon(
                        Icons.solar_power,
                        color: Colors.white,
                        size: 90,
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: 24),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFDCE8DC)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.cloud_sync, color: primaryGreen, size: 26),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Your records are saved locally. Use Sync while connected to Tailscale to upload them to your private PocketBase server.',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF536354),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                'Your Energy Tools',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: darkGreen,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Choose a section to manage your energy.',
                style: TextStyle(color: Colors.black54),
              ),
              const SizedBox(height: 20),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: items.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isWide ? columns : 1,
                  crossAxisSpacing: 18,
                  mainAxisSpacing: 18,
                  mainAxisExtent: 115,
                ),
                itemBuilder: (context, index) {
                  final item = items[index];

                  return InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => item.screen,
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: const Color(0xFFE2EAE0),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.035),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            height: 55,
                            width: 55,
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8F5E9),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Icon(
                              item.icon,
                              color: primaryGreen,
                              size: 29,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: darkGreen,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  item.subtitle,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                            color: primaryGreen,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 25),
              const Center(
                child: Text(
                  'Solar Sense • Smart Energy Management',
                  style: TextStyle(
                    color: Colors.black45,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
          );
        },
      ),
    );
  }
}
