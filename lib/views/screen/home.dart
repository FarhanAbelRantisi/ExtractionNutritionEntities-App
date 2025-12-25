import 'package:flutter/material.dart';
import '../widget/ekstraksi.dart';
import '../widget/evaluasi.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        toolbarHeight: 180,
        title: const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "Penerapan Named Entity\nRecognition (NER)Menggunakan\nArsitektur LayoutLM untuk\nEkstraksi Informasi Nutrisi pada\nLabel Makanan Kemasan",
            textAlign: TextAlign.left,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),

          // ===== CUSTOM BUTTON TAB =====
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _tabController.index = 0),
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        color: _tabController.index == 0
                            ? Color(0xFF0E6FCA) // active: blue
                            : Colors.white, // inactive: white
                        borderRadius: BorderRadius.circular(12),
                        border: _tabController.index == 0
                            ? null // active: no stroke
                            : Border.all(color: Color(0xFF0E6FCA), width: 2,), // inactive: stroke
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "Ekstraksi",
                        style: TextStyle(
                          color: _tabController.index == 0
                              ? Colors.white // active: text white
                              : Color(0xFF0E6FCA), // inactive: text blue
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _tabController.index = 1),
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        color: _tabController.index == 1
                            ? Color(0xFF0E6FCA)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: _tabController.index == 1
                            ? null
                            : Border.all(color: Colors.blue, width: 2,),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "Evaluasi",
                        style: TextStyle(
                          color: _tabController.index == 1
                              ? Colors.white
                              : Color(0xFF0E6FCA),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 6),

          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [
                EkstraksiFeature(),
                EvaluasiFeature(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
