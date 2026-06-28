import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'dart:ui'; 

void main() {
  runApp(const DailyNoteApp());
}

class DailyNoteApp extends StatelessWidget {
  const DailyNoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daily ✨',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        textTheme: GoogleFonts.lexendTextTheme(),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF7A00),
          primary: const Color(0xFFFF7A00),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class CurhatModel {
  final String id;
  final String title;
  String content; 
  final String mood; 
  final DateTime date;
  final List<Color> gradientColors;
  final Color textColor;
  final bool isVoiceNote;

  CurhatModel({
    required this.id,
    required this.title,
    required this.content,
    required this.mood,
    required this.date,
    required this.gradientColors,
    required this.textColor,
    this.isVoiceNote = false,
  });
}

class KeuanganModel {
  final String id; 
  final String description;
  final double amount;
  final bool isPemasukan; 
  final String category;
  final DateTime date;

  KeuanganModel({
    required this.id,
    required this.description,
    required this.amount,
    required this.isPemasukan,
    required this.category,
    required this.date,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0; 

  final List<CurhatModel> _listCurhat = [
    CurhatModel(
      id: 'c1',
      title: 'Hari yang Cerah!',
      content: 'Hari ini project Flutter-ku akhirnya jalan lancar bareng Gemini! Tampilannya makin keren pol dengan pembatas grafik yang pas di tengah.',
      mood: '😊 Senang',
      date: DateTime.now().subtract(const Duration(hours: 2)),
      gradientColors: [const Color(0xFF00B4DB), const Color(0xFF0083B0)], 
      textColor: Colors.white,
    ),
  ];

  final List<KeuanganModel> _listKeuangan = [
    KeuanganModel(
      id: '1',
      description: 'Saldo Awal',
      amount: 500000,
      isPemasukan: true,
      category: 'Tabungan',
      date: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    KeuanganModel(
      id: '2',
      description: 'Beli Kopi Creamy',
      amount: 35000,
      isPemasukan: false,
      category: 'Jajan',
      date: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    KeuanganModel(
      id: '3',
      description: 'Gajian Project Web',
      amount: 1500000,
      isPemasukan: true,
      category: 'Pendapatan',
      date: DateTime.now().subtract(const Duration(hours: 1)),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      CurhatTab(
        listCurhat: _listCurhat,
        onAdd: (newCurhat) => setState(() => _listCurhat.insert(0, newCurhat)),
        onUpdate: (id, newContent) => setState(() {
          final idx = _listCurhat.indexWhere((element) => element.id == id);
          if (idx != -1) _listCurhat[idx].content = newContent;
        }),
        onDelete: (id) => setState(() => _listCurhat.removeWhere((item) => item.id == id)),
      ),
      KeuanganTab(
        listKeuangan: _listKeuangan,
        onAdd: (newTransaction) => setState(() => _listKeuangan.insert(0, newTransaction)),
        onDelete: (id) => setState(() => _listKeuangan.removeWhere((item) => item.id == id)),
      ),
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 12, 
              spreadRadius: 2,
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          selectedItemColor: const Color(0xFFFF7A00),
          unselectedItemColor: Colors.grey.shade400,
          backgroundColor: Colors.white,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.star_rounded, size: 28),
              label: 'Mood & Cerita',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.wallet_rounded, size: 28),
              label: 'Dompetku',
            ),
          ],
        ),
      ),
    );
  }
}

// ================= TAB 1: CATATAN CURHAT =================
class CurhatTab extends StatefulWidget {
  final List<CurhatModel> listCurhat;
  final Function(CurhatModel) onAdd;
  final Function(String, String) onUpdate; 
  final Function(String) onDelete;

  const CurhatTab({super.key, required this.listCurhat, required this.onAdd, required this.onUpdate, required this.onDelete});

  @override
  State<CurhatTab> createState() => _CurhatTabState();
}

class _CurhatTabState extends State<CurhatTab> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0F2027), Color(0xFF203A43)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text('✨ Ruang Cerita & Mood', style: GoogleFonts.lexend(fontWeight: FontWeight.bold, color: Colors.white)),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: widget.listCurhat.isEmpty
            ? const Center(child: Text('Sunyi banget... Yuk tulis atau rekam cerita pertamamu!', style: TextStyle(color: Colors.white70)))
            : ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: widget.listCurhat.length,
                itemBuilder: (context, index) {
                  final item = widget.listCurhat[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: item.gradientColors, begin: Alignment.topLeft, end: Alignment.bottomRight),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(24),
                        onTap: () => _showDetailCurhatDialog(context, item), 
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Row(
                                      children: [
                                        if (item.isVoiceNote) ...[
                                          Icon(Icons.mic_rounded, color: item.textColor, size: 20),
                                          const SizedBox(width: 8),
                                        ],
                                        Expanded(child: Text(item.title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: item.textColor))),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(30)),
                                    child: Text(item.mood, style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: item.textColor)),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text(
                                item.content, 
                                maxLines: 2, 
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(color: item.textColor.withOpacity(0.9), height: 1.5),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Icon(Icons.access_time_rounded, size: 14, color: item.textColor.withOpacity(0.6)),
                                      const SizedBox(width: 6),
                                      Text(DateFormat('dd MMM yyyy • HH:mm').format(item.date), style: TextStyle(fontSize: 11, color: item.textColor.withOpacity(0.6))),
                                    ],
                                  ),
                                  IconButton(
                                    icon: Icon(Icons.delete_outline_rounded, color: item.textColor.withOpacity(0.7), size: 20),
                                    onPressed: () {
                                      widget.onDelete(item.id);
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _showAddCurhatDialog(context),
          label: const Text('Curhat Dong!', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
          icon: const Icon(Icons.add_comment_rounded, color: Colors.white),
          backgroundColor: const Color(0xFFFF7A00),
        ),
      ),
    );
  }

  void _showDetailCurhatDialog(BuildContext context, CurhatModel item) {
    final editContentController = TextEditingController(text: item.content);
    bool isPlaying = false;
    double audioProgress = 0.0;
    bool hasChanged = false; 

    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          child: StatefulBuilder(
            builder: (context, setDialogState) {
              return Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: item.gradientColors, begin: Alignment.topLeft, end: Alignment.bottomRight),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(color: Colors.white.withOpacity(0.25), borderRadius: BorderRadius.circular(30)),
                          child: Text(item.mood, style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: item.textColor)),
                        ),
                        Row(
                          children: [
                            if (hasChanged)
                              IconButton(
                                icon: const Icon(Icons.check_circle_rounded, color: Colors.white, size: 26),
                                onPressed: () {
                                  widget.onUpdate(item.id, editContentController.text);
                                  setState(() {}); 
                                  setDialogState(() {
                                    hasChanged = false;
                                  });
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Cerita berhasil diperbarui! ✨'), duration: Duration(seconds: 1)),
                                  );
                                },
                              ),
                            IconButton(
                              icon: Icon(Icons.close_rounded, color: item.textColor),
                              onPressed: () => Navigator.pop(context),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(item.title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: item.textColor)),
                    const SizedBox(height: 6),
                    Text(
                      DateFormat('dd MMMM yyyy • HH:mm').format(item.date), 
                      style: TextStyle(fontSize: 12, color: item.textColor.withOpacity(0.6)),
                    ),
                    const SizedBox(height: 20),

                    if (item.isVoiceNote) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              iconSize: 38,
                              icon: Icon(
                                isPlaying ? Icons.pause_circle_filled_rounded : Icons.play_circle_fill_rounded,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                setDialogState(() {
                                  isPlaying = !isPlaying;
                                  audioProgress = isPlaying ? 0.65 : 0.0; 
                                });
                              },
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  LinearProgressIndicator(
                                    value: audioProgress,
                                    backgroundColor: Colors.white24,
                                    color: const Color(0xFFFF7A00),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(isPlaying ? "0:28" : "0:00", style: const TextStyle(color: Colors.white70, fontSize: 11)),
                                      const Text("0:45", style: TextStyle(color: Colors.white70, fontSize: 11)),
                                    ],
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],

                    const Text('Kelanjutan / Tambahan Cerita:', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    ConstrainedBox(
                      constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.2),
                      child: TextField(
                        controller: editContentController,
                        maxLines: null,
                        style: TextStyle(fontSize: 15, color: item.textColor, height: 1.6),
                        cursorColor: Colors.white,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Tulis kelanjutan ceritamu di sini...',
                          hintStyle: TextStyle(color: Colors.white60),
                        ),
                        onChanged: (text) {
                          if (!hasChanged) {
                            setDialogState(() {
                              hasChanged = true;
                            });
                          }
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  void _showAddCurhatDialog(BuildContext context) {
    final titleController = TextEditingController();
    final contentController = TextEditingController();
    String selectedMood = '😊 Senang';
    List<Color> selectedGradient = [const Color(0xFF11998e), const Color(0xFF38ef7d)];
    Color selectedTextColor = Colors.white;
    int inputMethodIndex = 0; 
    bool isRecording = false;

    final moodsData = {
      '😊 Senang': {'gradient': [const Color(0xFF11998e), const Color(0xFF38ef7d)], 'text': Colors.white},
      '😢 Sedih': {'gradient': [const Color(0xFF3a7bd5), const Color(0xFF3a6073)], 'text': Colors.white},
      '😡 Marah': {'gradient': [const Color(0xFFcb2d3e), const Color(0xFFef473a)], 'text': Colors.white},
      '😰 Cemas': {'gradient': [const Color(0xFF654ea3), const Color(0xFFeaafc8)], 'text': Colors.white},
    };

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 20, right: 20, top: 22),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(16)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          GestureDetector(
                            onTap: () => setModalState(() => inputMethodIndex = 0),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                              decoration: BoxDecoration(
                                color: inputMethodIndex == 0 ? Colors.white : Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: const [Icon(Icons.edit_note_rounded, size: 18), SizedBox(width: 6), Text('Ketik Cerita')],
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () => setModalState(() => inputMethodIndex = 1),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                              decoration: BoxDecoration(
                                color: inputMethodIndex == 1 ? Colors.white : Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: const [Icon(Icons.mic_none_rounded, size: 18), SizedBox(width: 6), Text('Voice Note')],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text('Gimana suasana hatimu?', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: moodsData.keys.map((mood) {
                      final isSelected = selectedMood == mood;
                      final colors = moodsData[mood]!['gradient'] as List<Color>;
                      return GestureDetector(
                        onTap: () {
                          setModalState(() {
                            selectedMood = mood;
                            selectedGradient = colors;
                            selectedTextColor = moodsData[mood]!['text'] as Color;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                            gradient: isSelected ? LinearGradient(colors: colors) : null,
                            color: isSelected ? null : Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(mood, style: TextStyle(fontWeight: isSelected ? FontWeight.bold : FontWeight.normal, color: isSelected ? Colors.white : Colors.black87)),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  TextField(controller: titleController, decoration: const InputDecoration(labelText: 'Judul Catatan', border: OutlineInputBorder())),
                  const SizedBox(height: 12),
                  
                  inputMethodIndex == 0
                      ? TextField(controller: contentController, maxLines: 4, decoration: const InputDecoration(labelText: 'Tulis ceritamu di sini...', border: OutlineInputBorder()))
                      : Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                          decoration: BoxDecoration(color: Colors.orange.shade50, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.orange.shade200)),
                          child: Column(
                            children: [
                              IconButton(
                                iconSize: 54,
                                icon: Icon(isRecording ? Icons.stop_circle_rounded : Icons.mic_rounded, color: isRecording ? Colors.red : const Color(0xFFFF7A00)),
                                onPressed: () {
                                  setModalState(() {
                                    isRecording = !isRecording;
                                    if (!isRecording) {
                                      contentController.text = "🎙️ [Hasil Rekaman Voice Note] Ketuk detail kartu untuk memutar audio rekamannya kembali.";
                                    }
                                  });
                                },
                              ),
                              const SizedBox(height: 8),
                              Text(
                                isRecording ? 'Mendengarkan suara... Ketuk untuk selesai' : 'Ketuk mikrofon untuk mulai merekam suara',
                                style: TextStyle(fontSize: 12, color: isRecording ? Colors.red : Colors.black54, fontWeight: isRecording ? FontWeight.bold : FontWeight.normal),
                              ),
                            ],
                          ),
                        ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF7A00)),
                      onPressed: () {
                        if (titleController.text.isNotEmpty && contentController.text.isNotEmpty) {
                          widget.onAdd(CurhatModel(
                            id: DateTime.now().millisecondsSinceEpoch.toString(),
                            title: titleController.text,
                            content: contentController.text,
                            mood: selectedMood,
                            date: DateTime.now(),
                            gradientColors: selectedGradient,
                            textColor: selectedTextColor,
                            isVoiceNote: inputMethodIndex == 1,
                          ));
                          Navigator.pop(context);
                        }
                      },
                      child: const Text('Simpan ke Jurnal', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

// ================= TAB 2: ANALISIS KEUANGAN =================
class KeuanganTab extends StatefulWidget {
  final List<KeuanganModel> listKeuangan;
  final Function(KeuanganModel) onAdd;
  final Function(String) onDelete; 

  const KeuanganTab({super.key, required this.listKeuangan, required this.onAdd, required this.onDelete});

  @override
  State<KeuanganTab> createState() => _KeuanganTabState();
}

class _KeuanganTabState extends State<KeuanganTab> {
  int _selectedFilterType = 0; 

  @override
  Widget build(BuildContext context) {
    double totalPemasukan = 0;
    double totalPengeluaran = 0;

    List<FlSpot> lineChartSpots = [];
    double currentSaldoTrack = 0;
    
    List<KeuanganModel> sortedForChart = List.from(widget.listKeuangan);
    sortedForChart.sort((a, b) => a.date.compareTo(b.date));

    for (int i = 0; i < sortedForChart.length; i++) {
      final t = sortedForChart[i];
      if (t.isPemasukan) {
        totalPemasukan += t.amount;
        currentSaldoTrack += t.amount;
      } else {
        totalPengeluaran += t.amount;
        currentSaldoTrack -= t.amount;
      }
      lineChartSpots.add(FlSpot(i.toDouble(), currentSaldoTrack));
    }
    
    if (lineChartSpots.isEmpty) {
      lineChartSpots.add(const FlSpot(0, 0));
    }

    double saldo = totalPemasukan - totalPengeluaran;
    final currencyFormatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

    List<KeuanganModel> filteredList = widget.listKeuangan.where((item) {
      if (_selectedFilterType == 1) return item.isPemasukan;
      if (_selectedFilterType == 2) return !item.isPemasukan;
      return true;
    }).toList();

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)], 
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text('📊 Analisis Keuangan', style: GoogleFonts.lexend(fontWeight: FontWeight.bold, color: Colors.white)),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15), 
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.08), 
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(color: Colors.white.withOpacity(0.15), width: 1.5), 
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center, 
                      children: [
                        const Text('Sisa Saldo Dompet', style: TextStyle(color: Colors.white70, fontSize: 13)),
                        const SizedBox(height: 6),
                        Text(currencyFormatter.format(saldo), style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
                        
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Grafik Perjalanan Dana', style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 13, fontWeight: FontWeight.bold)),
                            Text(DateFormat('yyyy').format(DateTime.now()), style: const TextStyle(color: Colors.white60, fontSize: 12)),
                          ],
                        ),
                        const SizedBox(height: 16),
                        
                        SizedBox(
                          height: 160,
                          child: LineChart(
                            LineChartData(
                              gridData: FlGridData(
                                show: true,
                                drawVerticalLine: false,
                                getDrawingHorizontalLine: (value) => FlLine(color: Colors.white10, strokeWidth: 1),
                              ),
                              titlesData: FlTitlesData(
                                show: true,
                                rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    reservedSize: 22,
                                    interval: 1,
                                    getTitlesWidget: (value, meta) {
                                      int idx = value.toInt();
                                      if (idx >= 0 && idx < sortedForChart.length) {
                                        return Padding(
                                          padding: const EdgeInsets.only(top: 6),
                                          child: Text(
                                            DateFormat('HH:mm').format(sortedForChart[idx].date),
                                            style: const TextStyle(color: Colors.white60, fontSize: 9),
                                          ),
                                        );
                                      }
                                      return const Text('');
                                    },
                                  ),
                                ),
                              ),
                              borderData: FlBorderData(show: false),
                              lineBarsData: [
                                LineChartBarData(
                                  spots: lineChartSpots,
                                  isCurved: true,
                                  color: const Color(0xFF00E676),
                                  barWidth: 3.5,
                                  isStrokeCapRound: true,
                                  dotData: FlDotData(
                                    show: true,
                                    getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(
                                      radius: 4,
                                      color: const Color(0xFFFF7A00),
                                      strokeWidth: 1.5,
                                      strokeColor: Colors.white,
                                    ),
                                  ),
                                  belowBarData: BarAreaData(
                                    show: true,
                                    gradient: LinearGradient(
                                      colors: [const Color(0xFF00E676).withOpacity(0.25), const Color(0xFF00E676).withOpacity(0.0)],
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(width: 8, height: 8, decoration: const BoxDecoration(color: Color(0xFF00E676), shape: BoxShape.circle)),
                            const SizedBox(width: 6),
                            const Text('Arus Transaksi Berdasarkan Jam & Tanggal', style: TextStyle(color: Colors.white54, fontSize: 10)),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildFilterButton(0, 'Semua'),
                  _buildFilterButton(1, 'Pemasukan'),
                  _buildFilterButton(2, 'Pengeluaran'),
                ],
              ),
              const SizedBox(height: 20),

              Text('Riwayat Transaksi', style: GoogleFonts.lexend(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 12),
              
              filteredList.isEmpty
                  ? const Padding(
                      padding: EdgeInsets.symmetric(vertical: 30),
                      child: Center(child: Text('Tidak ada catatan transaksi.', style: TextStyle(color: Colors.white60))),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: filteredList.length,
                      itemBuilder: (context, index) {
                        final item = filteredList[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          decoration: BoxDecoration(color: Colors.white.withOpacity(0.06), borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white12)),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: item.isPemasukan ? const Color(0xFF00E676).withOpacity(0.15) : const Color(0xFFFF5252).withOpacity(0.15),
                              child: Icon(item.isPemasukan ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded, color: item.isPemasukan ? const Color(0xFF00E676) : const Color(0xFFFF5252), size: 18),
                            ),
                            title: Text(item.description, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white)),
                            subtitle: Text('${item.category} • ${DateFormat('dd MMM, HH:mm').format(item.date)}', style: const TextStyle(fontSize: 11, color: Colors.white54)),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '${item.isPemasukan ? "+" : "-"} ${currencyFormatter.format(item.amount)}',
                                  style: TextStyle(fontWeight: FontWeight.bold, color: item.isPemasukan ? const Color(0xFF00E676) : const Color(0xFFFF5252), fontSize: 14),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete_outline_rounded, color: Colors.white38, size: 18),
                                  onPressed: () => widget.onDelete(item.id),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => _showAddKeuanganDialog(context),
          backgroundColor: const Color(0xFFFF7A00),
          child: const Icon(Icons.add_rounded, color: Colors.white, size: 28),
        ),
      ),
    );
  }

  Widget _buildFilterButton(int index, String label) {
    bool isSelected = _selectedFilterType == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedFilterType = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFF7A00) : Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(label, style: TextStyle(color: isSelected ? Colors.white : Colors.white70, fontSize: 12, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
      ),
    );
  }

  void _showAddKeuanganDialog(BuildContext context) {
    final descController = TextEditingController();
    final amountController = TextEditingController();
    final catController = TextEditingController();
    bool isPemasukan = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 20, right: 20, top: 26),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Catat Transaksi', style: GoogleFonts.lexend(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ChoiceChip(
                        label: const Text('Pengeluaran'),
                        selected: !isPemasukan,
                        selectedColor: const Color(0xFFFFCDD2),
                        onSelected: (val) => setModalState(() => isPemasukan = false),
                      ),
                      const SizedBox(width: 16),
                      ChoiceChip(
                        label: const Text('Pemasukan'),
                        selected: isPemasukan,
                        selectedColor: const Color(0xFFC8E6C9),
                        onSelected: (val) => setModalState(() => isPemasukan = true),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  TextField(controller: descController, decoration: const InputDecoration(labelText: 'Keterangan', border: OutlineInputBorder())),
                  const SizedBox(height: 12),
                  TextField(
                    controller: amountController, 
                    keyboardType: TextInputType.number, 
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: const InputDecoration(labelText: 'Nominal (Rp)', border: OutlineInputBorder()),
                  ),
                  const SizedBox(height: 12),
                  TextField(controller: catController, decoration: const InputDecoration(labelText: 'Kategori', border: OutlineInputBorder())),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF7A00)),
                      onPressed: () {
                        final amt = double.tryParse(amountController.text) ?? 0;
                        if (descController.text.isNotEmpty && amt > 0) {
                          widget.onAdd(KeuanganModel(
                            id: DateTime.now().millisecondsSinceEpoch.toString(), 
                            description: descController.text,
                            amount: amt,
                            isPemasukan: isPemasukan,
                            category: catController.text.isEmpty ? 'Umum' : catController.text,
                            date: DateTime.now(),
                          ));
                          Navigator.pop(context);
                        }
                      },
                      child: const Text('Simpan', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            );
          },
        );
      },
    );
  }
}