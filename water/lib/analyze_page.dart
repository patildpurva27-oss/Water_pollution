import 'package:flutter/material.dart';
import 'api_service.dart';
import 'severity_bar_chart.dart';
import 'severity_pie_chart.dart';

class AnalyzePage extends StatefulWidget {
  const AnalyzePage({super.key});

  @override
  State<AnalyzePage> createState() => _AnalyzePageState();
}

class _AnalyzePageState extends State<AnalyzePage> {
  double severity = 0.0; // normalized 0–1
  String result = "";
  bool loading = false;

  /// 🔑 BACKEND KEYS (MUST MATCH FLASK)
  final Map<String, TextEditingController> fields = {
    "pH": TextEditingController(),
    "turbidity": TextEditingController(),
    "do": TextEditingController(),
    "bod": TextEditingController(),
    "cod": TextEditingController(),
    "nitrates": TextEditingController(),
  };

  /// 🏷️ LABELS
  final Map<String, String> labels = {
    "pH": "pH",
    "turbidity": "Turbidity",
    "do": "Dissolved Oxygen (DO)",
    "bod": "Biochemical Oxygen Demand (BOD)",
    "cod": "Chemical Oxygen Demand (COD)",
    "nitrates": "Nitrates",
  };

  /// 💡 HINTS
  final Map<String, String> hints = {
    "pH": "0 - 14",
    "turbidity": "NTU",
    "do": "mg/L",
    "bod": "mg/L",
    "cod": "mg/L",
    "nitrates": "mg/L",
  };

  Future<void> analyze() async {
    FocusScope.of(context).unfocus();
    setState(() => loading = true);

    final data = fields.map(
      (key, controller) =>
          MapEntry(key, double.tryParse(controller.text) ?? 0.0),
    );

    try {
      final response = await predictWaterQuality(data);

      final rawSeverity = (response["severity"] as num?)?.toDouble() ?? 0.0;

      setState(() {
        result = response["prediction"] ?? "";
        severity = (rawSeverity / 100).clamp(0.05, 1.0); // ✅ THIS LINE
      });
    } catch (e) {
      setState(() {
        result = "Error analyzing water";
        severity = 0.0;
      });
    } finally {
      setState(() => loading = false);
    }
  }

  Color getSeverityColor() {
    if (severity < 0.4) return Colors.green;
    if (severity < 0.7) return Colors.orange;
    return Colors.red;
  }

  String getSeverityLabel() {
    if (severity < 0.4) return "Good Quality";
    if (severity < 0.7) return "Moderate Quality";
    return "Poor Quality";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 236, 238, 247),
      appBar: AppBar(
        title: const Text("Water Analysis"),
        elevation: 0,
        flexibleSpace: const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF396AFC), Color(0xFF2948FF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          /// 🔬 INPUTS
          _sectionCard(
            title: "Water Parameters",
            child: Column(
              children:
                  fields.entries.map((entry) {
                    final key = entry.key;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: TextField(
                        controller: entry.value,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: labels[key],
                          hintText: hints[key],
                          prefixIcon: const Icon(Icons.science_outlined),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
            ),
          ),

          const SizedBox(height: 24),

          /// ▶️ ANALYZE BUTTON
          SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: loading ? null : analyze,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 6,
              ),
              child:
                  loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                        "Analyze Water",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                          color: Colors.white,
                        ),
                      ),
            ),
          ),

          const SizedBox(height: 28),

          /// 📊 RESULTS
          if (result.isNotEmpty) ...[
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: getSeverityColor().withOpacity(0.12),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Text(
                    getSeverityLabel(),
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: getSeverityColor(),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    result,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            _sectionCard(
              title: "Severity Analysis",
              child: Column(
                children: [
                  SizedBox(
                    height: 220,
                    child: SeverityBarChart(severity: severity),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 220,
                    child: SeverityPieChart(severity: severity),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _sectionCard({required String title, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}
