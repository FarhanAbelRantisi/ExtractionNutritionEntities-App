// lib/data/avg_metrik_evaluasi.dart

class AvgMetric {
  final String avgType; // 'Micro Avg' atau 'Macro Avg'
  final double precision;
  final double recall;
  final double f1Score;

  // PERBAIKAN: Tambahkan const pada konstruktor
  const AvgMetric({
    required this.avgType,
    required this.precision,
    required this.recall,
    required this.f1Score,
  });
}

// Data rata-rata metrik entitas (Micro dan Macro Avg) untuk semua 8 skenario model
const Map<String, List<AvgMetric>> avgEntityMetricsData = {
  // Skenario 1: LayoutLM Batch Size 4, LR 1e-5
  'LayoutLM Batch Size 4, LR 1e-5': [
    // Sekarang objek ini dapat dideklarasikan sebagai const
    const AvgMetric(avgType: 'Micro Avg', precision: 0.86, recall: 0.88, f1Score: 0.87),
    const AvgMetric(avgType: 'Macro Avg', precision: 0.57, recall: 0.61, f1Score: 0.58),
    const AvgMetric(avgType: 'Weighted Avg', precision: 0.85, recall: 0.88, f1Score: 0.87),
  ],

  // Skenario 2: LayoutLM Batch Size 8, LR 1e-5
  'LayoutLM Batch Size 8, LR 1e-5': [
    const AvgMetric(avgType: 'Micro Avg', precision: 0.82, recall: 0.84, f1Score: 0.83),
    const AvgMetric(avgType: 'Macro Avg', precision: 0.50, recall: 0.52, f1Score: 0.50),
    const AvgMetric(avgType: 'Weighted Avg', precision: 0.82, recall: 0.84, f1Score: 0.83),
  ],

  // Skenario 3: LayoutLM Batch Size 4, LR 2e-5
  'LayoutLM Batch Size 4, LR 2e-5': [
    const AvgMetric(avgType: 'Micro Avg', precision: 0.88, recall: 0.90, f1Score: 0.89),
    const AvgMetric(avgType: 'Macro Avg', precision: 0.64, recall: 0.67, f1Score: 0.65),
    const AvgMetric(avgType: 'Weighted Avg', precision: 0.88, recall: 0.90, f1Score: 0.89),
  ],

  // Skenario 4: LayoutLM Batch Size 8, LR 2e-5
  'LayoutLM Batch Size 8, LR 2e-5': [
    const AvgMetric(avgType: 'Micro Avg', precision: 0.87, recall: 0.89, f1Score: 0.88),
    const AvgMetric(avgType: 'Macro Avg', precision: 0.61, recall: 0.63, f1Score: 0.61),
    const AvgMetric(avgType: 'Weighted Avg', precision: 0.87, recall: 0.89, f1Score: 0.88),
  ],
  
  // Skenario 5: LayoutLM Batch Size 4, LR 3e-5
  'LayoutLM Batch Size 4, LR 3e-5': [
    const AvgMetric(avgType: 'Micro Avg', precision: 0.90, recall: 0.92, f1Score: 0.90),
    const AvgMetric(avgType: 'Macro Avg', precision: 0.67, recall: 0.71, f1Score: 0.69),
    const AvgMetric(avgType: 'Weighted Avg', precision: 0.90, recall: 0.92, f1Score: 0.90),
  ],

  // Skenario 6: LayoutLM Batch Size 8, LR 3e-5
  'LayoutLM Batch Size 8, LR 3e-5': [
    const AvgMetric(avgType: 'Micro Avg', precision: 0.88, recall: 0.90, f1Score: 0.89),
    const AvgMetric(avgType: 'Macro Avg', precision: 0.64, recall: 0.67, f1Score: 0.65),
    const AvgMetric(avgType: 'Weighted Avg', precision: 0.88, recall: 0.90, f1Score: 0.89),
  ],

  // Skenario 7: LayoutLM Batch Size 4, LR 5e-5
  'LayoutLM Batch Size 4, LR 5e-5': [
    const AvgMetric(avgType: 'Micro Avg', precision: 0.90, recall: 0.92, f1Score: 0.91),
    const AvgMetric(avgType: 'Macro Avg', precision: 0.75, recall: 0.75, f1Score: 0.73),
    const AvgMetric(avgType: 'Weighted Avg', precision: 0.90, recall: 0.92, f1Score: 0.91),
  ],

  // Skenario 8: LayoutLM Batch Size 8, LR 5e-5
  'LayoutLM Batch Size 8, LR 5e-5': [
    const AvgMetric(avgType: 'Micro Avg', precision: 0.89, recall: 0.91, f1Score: 0.90),
    const AvgMetric(avgType: 'Macro Avg', precision: 0.71, recall: 0.73, f1Score: 0.71),
    const AvgMetric(avgType: 'Weighted Avg', precision: 0.90, recall: 0.91, f1Score: 0.90),
  ],
};