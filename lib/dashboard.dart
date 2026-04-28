import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'graph_page.dart';

class DashboardPage extends StatefulWidget {
  DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final DatabaseReference _myRTDB = FirebaseDatabase.instanceFor(
    app: Firebase.app(),
    databaseURL: "https://smart-security-app-f02b9-default-rtdb.asia-southeast1.firebasedatabase.app",
  ).ref();

  final FlutterLocalNotificationsPlugin _notifikasiPlugin = FlutterLocalNotificationsPlugin();
  bool _dahKeluarnotifikasi = false;

  String suhu = '0';
  String lembap = '0';
  String gas = '0';
  String jarak = '0';
  String rssi = '0';
  String status = 'NORMAL';
  bool ledSwitch = false;
  bool buzzerSwitch = false;

  @override
  void initState() {
    super.initState();
    _setupNotifikasi();
    readSensor();
    readSwitchStatus();
  }

  void _setupNotifikasi() async {
    const AndroidInitializationSettings settingAndroid = AndroidInitializationSettings('@mipmap/ic_launcher');
    const InitializationSettings settingNotifikasi = InitializationSettings(android: settingAndroid);
    await _notifikasiPlugin.initialize(settingNotifikasi);
    _notifikasiPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.requestNotificationsPermission();
  }

  void _tembakNotifikasi() async {
    const AndroidNotificationDetails butiranAndroid = AndroidNotificationDetails(
      'saluran_bahaya', 'Amaran Kecemasan',
      importance: Importance.max, priority: Priority.high, color: Colors.red, playSound: true, enableVibration: true,
    );
    const NotificationDetails butiranNotifikasi = NotificationDetails(android: butiranAndroid);
    await _notifikasiPlugin.show(
      0, '⚠️ AMARAN BAHAYA!', 'Sistem mengesan bahaya. Sila periksa kawasan anda segera!', butiranNotifikasi,
    );
  }

  void readSensor() {
    _myRTDB.child('sistem_keselamatan/sensor/suhu').onValue.listen((event) {
      if (mounted) setState(() => suhu = event.snapshot.value.toString());
    });
    _myRTDB.child('sistem_keselamatan/sensor/kelembapan').onValue.listen((event) {
      if (mounted) setState(() => lembap = event.snapshot.value.toString());
    });
    _myRTDB.child('sistem_keselamatan/sensor/gas_mq135').onValue.listen((event) {
      if (mounted) setState(() => gas = event.snapshot.value.toString());
    });
    _myRTDB.child('sistem_keselamatan/sensor/jarak_ultrasonic').onValue.listen((event) {
      if (mounted) setState(() => jarak = event.snapshot.value.toString());
    });
    _myRTDB.child('sistem_keselamatan/sensor/rssi_ujian').onValue.listen((event) {
      if (mounted) setState(() => rssi = event.snapshot.value.toString());
    });

    _myRTDB.child('sistem_keselamatan/status_kecemasan').onValue.listen((event) {
      String statusBaru = event.snapshot.value.toString();
      if (mounted) {
        setState(() => status = statusBaru);
        if (statusBaru == 'BAHAYA' && !_dahKeluarnotifikasi) {
          _tembakNotifikasi();
          _dahKeluarnotifikasi = true;
        } else if (statusBaru == 'NORMAL') {
          _dahKeluarnotifikasi = false;
        }
      }
    });
  }

  void readSwitchStatus() {
    _myRTDB.child('sistem_keselamatan/actuator/led_status').onValue.listen((event) {
      if (mounted) setState(() => ledSwitch = (event.snapshot.value == true));
    });
    _myRTDB.child('sistem_keselamatan/actuator/buzzer_status').onValue.listen((event) {
      if (mounted) setState(() => buzzerSwitch = (event.snapshot.value == true));
    });
  }

  void updateLedStatus(bool value) {
    _myRTDB.child('sistem_keselamatan/actuator/led_status').set(value);
    setState(() => ledSwitch = value);
  }

  void updateBuzzerStatus(bool value) {
    _myRTDB.child('sistem_keselamatan/actuator/buzzer_status').set(value);
    setState(() => buzzerSwitch = value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Sensor Control', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.teal,
        actions: [
          IconButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => GraphPage()));
              },
              icon: Icon(Icons.show_chart, color: Colors.white)
          )
        ],
      ),
      backgroundColor: Colors.grey[100],
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(10.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 10),

                status == 'BAHAYA'
                    ? Lottie.network('https://lottie.host/f7e4c5b3-3a1b-4b2e-a5f1-3d2c1b0a9f8e/6D1Y7X2Q8W.json', height: 100, errorBuilder: (context, error, stackTrace) => Icon(Icons.warning, color: Colors.red, size: 80))
                    : Icon(Icons.shield, size: 80, color: Colors.teal),

                Text(
                  'STATUS : ' + status,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: status == 'BAHAYA' ? Colors.red : Colors.teal),
                ),

                SizedBox(height: 20),


                _buildSensorCard("Temperature", suhu + " C", Icons.thermostat),
                _buildSensorCard("Humidity", lembap + " %", Icons.water_drop),
                _buildSensorCard("Gas MQ135", gas, Icons.air),
                _buildSensorCard("Distance", jarak + " cm", Icons.radar),
                _buildSensorCard("WiFi RSSI", rssi + " dBm", Icons.wifi),

                SizedBox(height: 30),

                Text('IoT Control Panel', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.teal)),
                SizedBox(height: 10),

                Card(
                  elevation: 2,
                  child: ListTile(
                    title: Text('LED Switch', style: TextStyle(fontWeight: FontWeight.bold)),
                    trailing: Switch(activeColor: Colors.teal, value: ledSwitch, onChanged: (bool value) => updateLedStatus(value)),
                  ),
                ),
                SizedBox(height: 10),
                Card(
                  elevation: 2,
                  child: ListTile(
                    title: Text('Siren Buzzer', style: TextStyle(fontWeight: FontWeight.bold)),
                    trailing: Switch(activeColor: Colors.teal, value: buzzerSwitch, onChanged: (bool value) => updateBuzzerStatus(value)),
                  ),
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSensorCard(String title, String value, IconData icon) {
    return Card(
      elevation: 2,
      child: ListTile(
        leading: Icon(icon, color: Colors.teal, size: 40),
        title: Text(title, style: TextStyle(color: Colors.grey[700])),
        subtitle: Text(value, style: TextStyle(color: Colors.teal[900], fontWeight: FontWeight.bold, fontSize: 18)),
      ),
    );
  }
}