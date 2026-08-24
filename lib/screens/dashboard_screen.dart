import 'package:flutter/material.dart';
import 'login_screen.dart';

class DashboardScreen extends StatelessWidget {
  final String role;

  const DashboardScreen({
    super.key,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('$role Dashboard'),
        backgroundColor: const Color(0xFF3F51B5),
        foregroundColor: Colors.white,

        // Logout button
        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const LoginScreen(),
                ),
              );
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome, $role',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'MediDesk Clinic Management',
              style: TextStyle(
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 24),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,

                // Different dashboard according to role
                children: role == 'Reception'
                    ? [
                        _dashboardCard(
                          Icons.person_add_alt_1,
                          'Add Walk-In',
                        ),
                        _dashboardCard(
                          Icons.monitor_heart_outlined,
                          'Vitals',
                        ),
                        _dashboardCard(
                          Icons.people_outline,
                          'Patients',
                        ),
                        _dashboardCard(
                          Icons.calendar_month,
                          'Appointments',
                        ),
                        _dashboardCard(
                          Icons.receipt_long,
                          'Billing',
                        ),
                        _dashboardCard(
                          Icons.analytics_outlined,
                          'OPD Analytics',
                        ),
                      ]
                    : [
                        _dashboardCard(
                          Icons.people_outline,
                          'Today\'s Patients',
                        ),
                        _dashboardCard(
                          Icons.history,
                          'Patient History',
                        ),
                        _dashboardCard(
                          Icons.medical_information_outlined,
                          'Consultation',
                        ),
                        _dashboardCard(
                          Icons.medication_outlined,
                          'Medicines',
                        ),
                        _dashboardCard(
                          Icons.description_outlined,
                          'Prescription',
                        ),
                        _dashboardCard(
                          Icons.auto_awesome,
                          'AI Tools',
                        ),
                      ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _dashboardCard(
    IconData icon,
    String title,
  ) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 38,
                color: const Color(0xFF3F51B5),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}