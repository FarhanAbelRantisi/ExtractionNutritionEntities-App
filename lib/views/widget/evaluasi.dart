import 'package:flutter/material.dart';
import '../../data/metrik_evaluasi_entitas.dart';
import '../../data/avg_metrik_evaluasi_entitas.dart';
import '../../data/metrik_evaluasi.dart';

const List<String> modelScenarios = [
  'LayoutLM Batch Size 4, LR 1e-5',
  'LayoutLM Batch Size 8, LR 1e-5',
  'LayoutLM Batch Size 4, LR 2e-5',
  'LayoutLM Batch Size 8, LR 2e-5',
  'LayoutLM Batch Size 4, LR 3e-5',
  'LayoutLM Batch Size 8, LR 3e-5',
  'LayoutLM Batch Size 4, LR 5e-5',
  'LayoutLM Batch Size 8, LR 5e-5',
];

class EvaluasiFeature extends StatefulWidget {
  const EvaluasiFeature({super.key});

  @override
  State<EvaluasiFeature> createState() => _EvaluasiFeatureState();
}

class _EvaluasiFeatureState extends State<EvaluasiFeature> {
  String? selectedModel = modelScenarios.first;

  String _getModelKey(String modelName) {
    return modelName
        .replaceAll('LayoutLM Batch Size ', '')
        .replaceAll(', LR ', '_')
        .replaceAll('-', '');
  }

  // Helper untuk mendapatkan path grafik Loss
  String _getLossImagePath(String modelName) {
    return 'assets/grafik_loss_${_getModelKey(modelName)}.png';
  }

  // Helper untuk mendapatkan path grafik F1-Score
  String _getF1ScoreImagePath(String modelName) {
    return 'assets/grafik_f1score_${_getModelKey(modelName)}.png';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: <Widget>[
          // Dropdown Pemilihan Model (Wireframe 2)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                value: selectedModel,
                icon: const Icon(Icons.arrow_downward),
                iconEnabledColor: Colors.grey, // icon dropdown biru
                elevation: 16,
                style: const TextStyle(
                  color: Color(0xFF0E6FCA), // teks terpilih biru
                  fontSize: 16,
                ),
                dropdownColor: Colors.white, // background popup putih
                onChanged: (String? newValue) {
                  setState(() {
                    selectedModel = newValue;
                  });
                },
                items: modelScenarios.map<DropdownMenuItem<String>>((String value) {
                  final bool isSelectedItem = value == selectedModel;

                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(
                      value,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: isSelectedItem ? FontWeight.w600 : FontWeight.normal,
                        color: isSelectedItem ? Color(0xFF0E6FCA) : Colors.black, // selected biru, lainnya hitam
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Tampilan Hasil Evaluasi (berdasarkan model yang dipilih)
          Expanded(
            child: SingleChildScrollView(
              child: selectedModel == null
                  ? const Center(child: Text('Silakan pilih skenario model.'))
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Skenario: $selectedModel',
                            style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold)),

                        const SizedBox(height: 8),
                        const Divider(),
                        const SizedBox(height: 8),

                        // --- Grafik Loss ---
                        const Text('Grafik Loss',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                        const SizedBox(height: 8),
                        Center(
                          child: Image.asset(
                            _getLossImagePath(selectedModel!),
                            errorBuilder: (context, error, stackTrace) => Text(
                                'Grafik Loss tidak ditemukan. Path yang dicari: ${_getLossImagePath(selectedModel!)}'),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // --- Grafik F1-Score ---
                        const Text('Grafik F1-Score',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                        const SizedBox(height: 8),
                        Center(
                          child: Image.asset(
                            _getF1ScoreImagePath(selectedModel!),
                            errorBuilder: (context, error, stackTrace) => Text(
                                'Grafik F1-Score tidak ditemukan. Path yang dicari: ${_getF1ScoreImagePath(selectedModel!)}'),
                          ),
                        ),
                        const SizedBox(height: 24),

                        // --- Metrik Evaluasi Keseluruhan ---
                        const Text('Metrik Evaluasi Keseluruhan',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        _buildOverallMetricTable(
                            overallMetricsData[selectedModel!]!),
                        const SizedBox(height: 24),

                        // --- Rata-rata Metrik Evaluasi Entitas ---
                        const Text(
                            'Rata-rata Metrik Evaluasi Entitas',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        _buildAvgMetricTable(
                            avgEntityMetricsData[selectedModel!]!),
                        const SizedBox(height: 24),

                        // --- Metrik Evaluasi per Entitas ---
                        const Text('Metrik Evaluasi per Entitas',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        _buildEntityMetricTable(
                            entityMetricsData[selectedModel!]!),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget untuk tabel Metrik Evaluasi Keseluruhan
  Widget _buildOverallMetricTable(OverallMetric metric) {
    return SizedBox(
      width: double.infinity,
      child: DataTable(
        columnSpacing: 10,
        columns: const [
          DataColumn(label: Text('Accuracy',  style: TextStyle(fontWeight: FontWeight.bold))),
          DataColumn(label: Text('Precision', style: TextStyle(fontWeight: FontWeight.bold))),
          DataColumn(label: Text('Recall',    style: TextStyle(fontWeight: FontWeight.bold))),
          DataColumn(label: Text('F1-Score',  style: TextStyle(fontWeight: FontWeight.bold))),
        ],
        rows: [
          DataRow(cells: [
            DataCell(Text(metric.accuracy.toStringAsFixed(3))),
            DataCell(Text(metric.precision.toStringAsFixed(3))),
            DataCell(Text(metric.recall.toStringAsFixed(3))),
            DataCell(Text(metric.f1Score.toStringAsFixed(3))),
          ]),
        ],
      ),
    );
  }

  // Widget untuk tabel Rata-rata Metrik Entitas
  Widget _buildAvgMetricTable(List<AvgMetric> metrics) {
    return SizedBox(
      width: double.infinity,
      child: DataTable(
        columnSpacing: 10,
        columns: const [
          DataColumn(label: Text('Avg',       style: TextStyle(fontWeight: FontWeight.bold))),
          DataColumn(label: Text('Precision', style: TextStyle(fontWeight: FontWeight.bold))),
          DataColumn(label: Text('Recall',    style: TextStyle(fontWeight: FontWeight.bold))),
          DataColumn(label: Text('F1-Score',  style: TextStyle(fontWeight: FontWeight.bold))),
        ],
        rows: metrics.map((m) {
          return DataRow(cells: [
            DataCell(Text(
              m.avgType,
              style: const TextStyle(fontWeight: FontWeight.bold),
            )),
            DataCell(Text(m.precision.toStringAsFixed(3))),
            DataCell(Text(m.recall.toStringAsFixed(3))),
            DataCell(Text(m.f1Score.toStringAsFixed(3))),
          ]);
        }).toList(),
      ),
    );
  }

  // Widget untuk tabel Metrik Evaluasi per Entitas
  Widget _buildEntityMetricTable(List<EntityMetric> metrics) {
    return SizedBox(
      width: double.infinity,
      child: DataTable(
        horizontalMargin: 0,
        columnSpacing: 10,
        columns: const [
          DataColumn(label: Text('Label',     style: TextStyle(fontWeight: FontWeight.bold))),
          DataColumn(label: Text('Precision', style: TextStyle(fontWeight: FontWeight.bold))),
          DataColumn(label: Text('Recall',    style: TextStyle(fontWeight: FontWeight.bold))),
          DataColumn(label: Text('F1-Score',  style: TextStyle(fontWeight: FontWeight.bold))),
        ],
        rows: metrics.map((m) {
          return DataRow(cells: [
            DataCell(Text(m.label)),
            DataCell(Text(m.precision.toStringAsFixed(2))),
            DataCell(Text(m.recall.toStringAsFixed(2))),
            DataCell(Text(m.f1Score.toStringAsFixed(2))),
          ]);
        }).toList(),
      ),
    );
  }
}