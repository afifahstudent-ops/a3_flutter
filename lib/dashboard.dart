import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fl_chart/fl_chart.dart';

// =====================================================
// MAIN DASHBOARD
// =====================================================

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    DashboardScreen(),
    MonitoringScreen(),
    ControlScreen(),
    HistoryScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.sensors),
            label: 'Monitoring',
          ),
          NavigationDestination(
            icon: Icon(Icons.tune),
            label: 'Control',
          ),
          NavigationDestination(
            icon: Icon(Icons.show_chart),
            label: 'History',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

// =====================================================
// SENSOR CARD
// =====================================================

Widget sensorCard(
    String title,
    String value,
    String unit,
    IconData icon,
    Color color,
    ) {
  return Card(
    elevation: 3,
    child: Padding(
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            '$value $unit',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    ),
  );
}

// =====================================================
// DASHBOARD SCREEN
// =====================================================

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LAB SAFETY DASHBOARD'),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.green.shade100,
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Column(
              children: [
                Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 45,
                ),
                SizedBox(height: 8),
                Text(
                  'SYSTEM NORMAL',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                Text('Laboratory Safety Monitoring Active'),
              ],
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'LIVE SENSOR READINGS',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.25,
            children: [
              sensorCard(
                'Light Intensity',
                '1850',
                'ADC',
                Icons.light_mode,
                Colors.orange,
              ),
              sensorCard(
                'Distance',
                '75.0',
                'cm',
                Icons.social_distance,
                Colors.blue,
              ),
              sensorCard(
                'Human Presence',
                'Detected',
                '',
                Icons.person,
                Colors.purple,
              ),
              sensorCard(
                'Temperature',
                '28.5',
                '°C',
                Icons.thermostat,
                Colors.red,
              ),
              sensorCard(
                'Humidity',
                '65.0',
                '%',
                Icons.water_drop,
                Colors.teal,
              ),
              sensorCard(
                'Buzzer',
                'OFF',
                '',
                Icons.notifications_active,
                Colors.green,
              ),
            ],
          ),

          const SizedBox(height: 20),

          const Text(
            'SENSOR STATUS',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.check_circle,
                      color: Colors.green),
                  title: Text('LDR Sensor'),
                  trailing: Text('NORMAL'),
                ),
                ListTile(
                  leading: Icon(Icons.check_circle,
                      color: Colors.green),
                  title: Text('Ultrasonic Sensor'),
                  trailing: Text('NORMAL'),
                ),
                ListTile(
                  leading: Icon(Icons.check_circle,
                      color: Colors.green),
                  title: Text('PIR Sensor'),
                  trailing: Text('ACTIVE'),
                ),
                ListTile(
                  leading: Icon(Icons.check_circle,
                      color: Colors.green),
                  title: Text('DHT11 Sensor'),
                  trailing: Text('NORMAL'),
                ),
                ListTile(
                  leading: Icon(Icons.check_circle,
                      color: Colors.green),
                  title: Text('Warning Buzzer'),
                  trailing: Text('OFF'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// LIVE MONITORING SCREEN
// =====================================================

class MonitoringScreen extends StatelessWidget {
  const MonitoringScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Live Monitoring')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          sensorCard(
            'Light Intensity',
            '1850',
            'ADC',
            Icons.light_mode,
            Colors.orange,
          ),
          sensorCard(
            'Ultrasonic Distance',
            '75.0',
            'cm',
            Icons.social_distance,
            Colors.blue,
          ),
          sensorCard(
            'Human Presence',
            'Detected',
            '',
            Icons.person,
            Colors.purple,
          ),
          sensorCard(
            'DHT11 Temperature',
            '28.5',
            '°C',
            Icons.thermostat,
            Colors.red,
          ),
          sensorCard(
            'DHT11 Humidity',
            '65.0',
            '%',
            Icons.water_drop,
            Colors.teal,
          ),
          sensorCard(
            'Warning Buzzer',
            'OFF',
            '',
            Icons.notifications_active,
            Colors.green,
          ),
        ],
      ),
    );
  }
}

// =====================================================
// ACTUATOR CONTROL SCREEN
// NO RELAY - BUZZER ONLY
// =====================================================

class ControlScreen extends StatefulWidget {
  const ControlScreen({super.key});

  @override
  State<ControlScreen> createState() => _ControlScreenState();
}

class _ControlScreenState extends State<ControlScreen> {
  bool manualMode = false;
  bool buzzerOn = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Actuator Control')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'CONTROL MODE',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          Card(
            child: SwitchListTile(
              title: const Text('Manual Mode'),
              subtitle: Text(
                manualMode ? 'Manual Control' : 'Automatic Control',
              ),
              value: manualMode,
              onChanged: (value) {
                setState(() {
                  manualMode = value;
                });
              },
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'WARNING BUZZER',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          Card(
            child: SwitchListTile(
              title: const Text('Buzzer'),
              subtitle: const Text('Manual buzzer simulation'),
              value: buzzerOn,
              onChanged: manualMode
                  ? (value) {
                setState(() {
                  buzzerOn = value;
                });
              }
                  : null,
            ),
          ),

          const SizedBox(height: 15),

          Card(
            child: ListTile(
              leading: Icon(
                buzzerOn ? Icons.volume_up : Icons.volume_off,
                color: buzzerOn ? Colors.red : Colors.green,
              ),
              title: const Text('Buzzer Status'),
              trailing: Text(
                buzzerOn ? 'ON' : 'OFF',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: buzzerOn ? Colors.red : Colors.green,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// HISTORY SCREEN WITH GRAPHS
// =====================================================

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  Widget graphCard(String title, List<double> values, String unit) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 180,
              child: LineChart(
                LineChartData(
                  gridData: const FlGridData(show: true),
                  titlesData: const FlTitlesData(
                    topTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      spots: List.generate(
                        values.length,
                            (index) => FlSpot(
                          index.toDouble(),
                          values[index],
                        ),
                      ),
                      isCurved: true,
                      dotData: const FlDotData(show: true),
                      belowBarData: BarAreaData(show: false),
                    ),
                  ],
                ),
              ),
            ),
            Text('Unit: $unit'),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Historical Data')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          graphCard(
            'Temperature History',
            [27, 27.5, 28, 28.5, 29, 28.5, 28],
            '°C',
          ),
          graphCard(
            'Humidity History',
            [60, 62, 63, 65, 67, 65, 64],
            '%',
          ),
          graphCard(
            'Ultrasonic Distance History',
            [80, 78, 76, 75, 73, 75, 75],
            'cm',
          ),
          graphCard(
            'Light Intensity History',
            [1700, 1750, 1800, 1850, 1900, 1850, 1850],
            'ADC',
          ),
          graphCard(
            'PIR Sensor History',
            [0, 1, 1, 0, 1, 1, 1],
            'Presence',
          ),
        ],
      ),
    );
  }
}

// =====================================================
// SETTINGS SCREEN
// =====================================================

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Icon(
            Icons.account_circle,
            size: 80,
            color: Colors.blue,
          ),

          const SizedBox(height: 12),

          Center(
            child: Text(
              user?.email ?? 'User Account',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 25),

          const ListTile(
            leading: Icon(Icons.info),
            title: Text('Smart Laboratory Safety Monitoring System'),
            subtitle: Text('ESP32 | Firebase | DHT11'),
          ),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Logout'),
            onTap: () async {
              await FirebaseAuth.instance.signOut();
            },
          ),
        ],
      ),
    );
  }
}