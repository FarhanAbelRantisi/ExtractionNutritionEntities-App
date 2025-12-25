// lib/data/metrik_evaluasi.dart

class OverallMetric {
  final double accuracy;
  final double precision;
  final double recall;
  final double f1Score;

  // PERBAIKAN: Tambahkan const pada konstruktor
  const OverallMetric({
    required this.accuracy,
    required this.precision,
    required this.recall,
    required this.f1Score,
  });
}

// Data metrik evaluasi keseluruhan untuk semua 8 skenario model
const Map<String, OverallMetric> overallMetricsData = {
  // Sekarang objek ini dapat dideklarasikan sebagai const
  'LayoutLM Batch Size 4, LR 1e-5': const OverallMetric(accuracy: 0.9746, precision: 0.8371, recall: 0.8709, f1Score: 0.8536),
  'LayoutLM Batch Size 8, LR 1e-5': const OverallMetric(accuracy: 0.9689, precision: 0.7830, recall: 0.8346, f1Score: 0.8079),
  'LayoutLM Batch Size 4, LR 2e-5': const OverallMetric(accuracy: 0.9835, precision: 0.8890, recall: 0.9121, f1Score: 0.9004),
  'LayoutLM Batch Size 8, LR 2e-5': const OverallMetric(accuracy: 0.9791, precision: 0.8523, recall: 0.8928, f1Score: 0.8721),
  'LayoutLM Batch Size 4, LR 3e-5': const OverallMetric(accuracy: 0.9850, precision: 0.9030, recall: 0.9309, f1Score: 0.9167),
  'LayoutLM Batch Size 8, LR 3e-5': const OverallMetric(accuracy: 0.9813, precision: 0.8732, recall: 0.9049, f1Score: 0.8888),
  'LayoutLM Batch Size 4, LR 5e-5': const OverallMetric(accuracy: 0.9867, precision: 0.9185, recall: 0.9354, f1Score: 0.9269),
  'LayoutLM Batch Size 8, LR 5e-5': const OverallMetric(accuracy: 0.9856, precision: 0.9064, recall: 0.9296, f1Score: 0.9197),
};