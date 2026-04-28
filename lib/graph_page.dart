import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fl_chart/fl_chart.dart';

class GraphPage extends StatefulWidget {
  GraphPage({super.key});

  @override
  State<GraphPage> createState() => _GraphPageState();
}

class _GraphPageState extends State<GraphPage> {
  List<FlSpot> suhuData = [];
  List<FlSpot> lembapData = [];

  @override
  void initState() {
    super.initState();
    _panggilDataFirestore();
  }

  void _panggilDataFirestore() {
    FirebaseFirestore.instance
        .collection('sensor_history')
        .orderBy('masa', descending: false)
        .limit(20)
        .snapshots()
        .listen((QuerySnapshot snapshot) {

      List<FlSpot> senaraiSuhu = [];
      List<FlSpot> senaraiLembap = [];
      double indexX = 0;

      for (var dokumen in snapshot.docs) {
        var data = dokumen.data() as Map<String, dynamic>;

        double nilaiSuhu = double.tryParse(data['suhu'].toString()) ?? 0;
        double nilaiLembap = double.tryParse(data['kelembapan'].toString()) ?? 0;

        senaraiSuhu.add(FlSpot(indexX, nilaiSuhu));
        senaraiLembap.add(FlSpot(indexX, nilaiLembap));
        indexX++;
      }

      if (mounted) {
        setState(() {
          suhuData = senaraiSuhu;
          lembapData = senaraiLembap;
        });
      }
    });
  }


  Widget _getTitles(double value, TitleMeta meta) {
    return Text(
      value.toInt().toString(),
      style: TextStyle(color: Colors.teal[800], fontSize: 10, fontWeight: FontWeight.bold),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text('Historical Graphs', style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.teal
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 20),
              Text('Temperature History (°C)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.teal)),
              SizedBox(height: 30),


              SizedBox(
                  height: 250,
                  child: LineChart(
                    LineChartData(

                      gridData: FlGridData(
                        show: true,
                        drawVerticalLine: true,
                        getDrawingHorizontalLine: (value) => FlLine(color: Colors.teal.withOpacity(0.1), strokeWidth: 1),
                        getDrawingVerticalLine: (value) => FlLine(color: Colors.teal.withOpacity(0.1), strokeWidth: 1),
                      ),

                      titlesData: FlTitlesData(
                        show: true,
                        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        bottomTitles: AxisTitles(
                          axisNameWidget: Text('Data Index', style: TextStyle(fontSize: 12, color: Colors.teal)),
                          sideTitles: SideTitles(showTitles: true, reservedSize: 30, getTitlesWidget: _getTitles),
                        ),
                        leftTitles: AxisTitles(
                          axisNameWidget: Text('Value (°C)', style: TextStyle(fontSize: 12, color: Colors.teal)),
                          sideTitles: SideTitles(showTitles: true, reservedSize: 40, getTitlesWidget: _getTitles),
                        ),
                      ),
                      borderData: FlBorderData(show: true, border: Border.all(color: Colors.teal.withOpacity(0.3))),
                      lineBarsData: [
                        LineChartBarData(spots: suhuData, isCurved: true, color: Colors.red, barWidth: 4, dotData: FlDotData(show: true)),
                      ],
                    ),
                  )
              ),

              SizedBox(height: 50),

              Text('Humidity History (%)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.teal)),
              SizedBox(height: 30),


              SizedBox(
                  height: 250,
                  child: LineChart(
                    LineChartData(
                      gridData: FlGridData(
                        show: true,
                        drawVerticalLine: true,
                        getDrawingHorizontalLine: (value) => FlLine(color: Colors.teal.withOpacity(0.1), strokeWidth: 1),
                        getDrawingVerticalLine: (value) => FlLine(color: Colors.teal.withOpacity(0.1), strokeWidth: 1),
                      ),
                      titlesData: FlTitlesData(
                        show: true,
                        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        bottomTitles: AxisTitles(
                          axisNameWidget: Text('Data Index', style: TextStyle(fontSize: 12, color: Colors.teal)),
                          sideTitles: SideTitles(showTitles: true, reservedSize: 30, getTitlesWidget: _getTitles),
                        ),
                        leftTitles: AxisTitles(
                          axisNameWidget: Text('Value (%)', style: TextStyle(fontSize: 12, color: Colors.teal)),
                          sideTitles: SideTitles(showTitles: true, reservedSize: 40, getTitlesWidget: _getTitles),
                        ),
                      ),
                      borderData: FlBorderData(show: true, border: Border.all(color: Colors.teal.withOpacity(0.3))),
                      lineBarsData: [
                        LineChartBarData(spots: lembapData, isCurved: true, color: Colors.blue, barWidth: 4, dotData: FlDotData(show: true)),
                      ],
                    ),
                  )
              ),
              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}