import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;

const String nerApiEndpoint =
    'https://nutrition-api-464605127931.asia-southeast2.run.app/ner-from-json';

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

class EkstraksiFeature extends StatefulWidget {
  const EkstraksiFeature({super.key});

  @override
  State<EkstraksiFeature> createState() => _EkstraksiFeatureState();
}

class _EkstraksiFeatureState extends State<EkstraksiFeature> {
  String? uploadedJsonData;
  String? fileName;
  bool _isLoading = false;
  String? _nerResultPretty; // untuk menampilkan hasil ner_results

  // Fungsi untuk memilih file JSON dari HP
  Future<void> _uploadFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
      );

      // User batal pilih file
      if (result == null || result.files.isEmpty) {
        return;
      }

      final file = result.files.first;

      // Di Android/iOS, path biasanya tersedia
      if (file.path != null) {
        final fileContent = await File(file.path!).readAsString();

        setState(() {
          fileName = file.name;
          uploadedJsonData = fileContent;
          _nerResultPretty = null; // reset hasil sebelumnya
        });
      } else if (file.bytes != null) {
        // Fallback kalau path null (misalnya di Web / beberapa platform)
        final fileContent = utf8.decode(file.bytes!);
        setState(() {
          fileName = file.name;
          uploadedJsonData = fileContent;
          _nerResultPretty = null;
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gagal membaca file JSON.')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Terjadi error saat memilih file: $e')),
      );
    }
  }

  // Memanggil API NER di backend (Cloud Run)
  Future<void> _ekstrakData() async {
    if (uploadedJsonData == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Silakan unggah file JSON terlebih dahulu.')),
      );
      return;
    }

    Map<String, dynamic> payload;
    try {
      payload = jsonDecode(uploadedJsonData!) as Map<String, dynamic>;
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Format JSON tidak valid: $e')),
      );
      return;
    }

    // Validasi bahwa struktur sesuai yang diharapkan backend:
    // { "tokens": [...], "bboxes": [...] }
    if (!payload.containsKey('tokens') || !payload.containsKey('bboxes')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'JSON harus memiliki key "tokens" dan "bboxes".',
          ),
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
      _nerResultPretty = null;
    });

    try {
      final response = await http.post(
        Uri.parse(nerApiEndpoint),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(payload),
      );

      if (!mounted) return;

      if (response.statusCode == 200) {
        final Map<String, dynamic> data =
            jsonDecode(response.body) as Map<String, dynamic>;

        // backend mengembalikan:
        // { "total_tokens": ..., "ner_results": { ... } }
        final nerResults = data['ner_results'];

        setState(() {
          _nerResultPretty =
              const JsonEncoder.withIndent('  ').convert(nerResults);
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Ekstraksi NER berhasil diproses.')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Gagal memproses NER. Status: ${response.statusCode}',
            ),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error saat memanggil API: $e')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          // ====== UPLOAD FILE CONTAINER (DESAIN BARU) ======
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade400),
            ),
            child: Row(
              children: [
                // Icon inbox / file
                SizedBox(
                  width: 38,
                  height: 38,
                  child: const Icon(
                    Icons.move_to_inbox_rounded,
                    color: Color(0xFF0E6FCA),
                    size: 30,
                  ),
                ),
                const SizedBox(width: 6),

                // Nama file (muncul setelah upload)
                Expanded(
                  child: Text(
                    fileName ?? '',
                    style: TextStyle(
                      fontStyle: FontStyle.italic,
                      color: fileName == null
                          ? Colors.grey.shade600
                          : Colors.black,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                const SizedBox(width: 12),

                // Tombol "Choose File"
                ElevatedButton(
                  onPressed: _isLoading ? null : _uploadFile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[500],
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    textStyle: const TextStyle(fontSize: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Choose File'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          const Text(
            'Pratinjau Data',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          const SizedBox(height: 8),

          // ====== PREVIEW JSON (TINGGI TETAP + BISA SCROLL SAAT ADA DATA) ======
          SizedBox(
            height: 260, // tinggi area preview
            child: Container(
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(5.0),
                color: Colors.white,
              ),
              child: uploadedJsonData == null
                  ? Center(
                      child: Text(
                        'Belum ada data JSON yang diunggah.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey.shade600,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    )
                  : SingleChildScrollView(
                      child: Text(
                        uploadedJsonData!,
                        style: const TextStyle(
                          fontSize: 14,
                          fontFamily: 'monospace',
                          color: Colors.black,
                        ),
                      ),
                    ),
            ),
          ),

          const SizedBox(height: 16),

          // ====== TOMBOL EKSTRAK ======
          ElevatedButton.icon(
            onPressed: (!_isLoading && uploadedJsonData != null)
                ? _ekstrakData
                : null,
            icon: _isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.data_object),
            label: Text(_isLoading ? 'Memproses...' : 'Ekstrak'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0E6FCA),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
            ),
          ),

          const SizedBox(height: 16),

          if (_nerResultPretty != null) ...[
            const Text(
              'Hasil Ekstraksi',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(5.0),
                color: Colors.grey[50],
              ),
              constraints: const BoxConstraints(maxHeight: 200),
              child: SingleChildScrollView(
                child: Text(
                  _nerResultPretty!,
                  style: const TextStyle(fontFamily: 'monospace'),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}