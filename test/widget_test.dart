import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:daily_note_app/main.dart';

void main() {
  testWidgets('Memastikan aplikasi Rams Journal berhasil terbuka', (WidgetTester tester) async {
    // Membuka aplikasi
    await tester.pumpWidget(const DailyNoteApp());

    // Memverifikasi apakah teks di AppBar utama muncul dengan benar
    expect(find.text('📊 Analisis Keuangan'), findsOneWidget);

    // Memverifikasi keberadaan tombol tambah transaksi
    expect(find.byType(FloatingActionButton), findsOneWidget);
  });
}