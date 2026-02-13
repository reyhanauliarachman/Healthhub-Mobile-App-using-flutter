import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class RekomendasiObatPage extends StatefulWidget {
  @override
  _RekomendasiObatPageState createState() => _RekomendasiObatPageState();
}

class _RekomendasiObatPageState extends State<RekomendasiObatPage> {
  final TextEditingController _keluhanController = TextEditingController();
  List<Map<String, dynamic>>? _obatRekomendasi;
  bool _isLoading = false;

  Future<void> _dapatkanRekomendasi() async {
    final keluhan = _keluhanController.text.trim();
    if (keluhan.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Masukkan keluhan/gejala terlebih dahulu')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final response = await http.post(
        Uri.parse('http://10.0.2.2:5000/predict'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'gejala': keluhan}),
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        final rekomendasi = decoded['rekomendasi_obat'];

        setState(() {
          _obatRekomendasi = rekomendasi
              .map<Map<String, dynamic>>((item) => {
                    'obat': item['obat'],
                    'probabilitas': item['probabilitas'],
                  })
              .toList();
        });
      } else {
        setState(() {
          _obatRekomendasi = [
            {'obat': 'Gagal mendapatkan rekomendasi', 'probabilitas': 0.0}
          ];
        });
      }
    } catch (e) {
      setState(() {
        _obatRekomendasi = [
          {'obat': 'Terjadi kesalahan: ${e.toString()}', 'probabilitas': 0.0}
        ];
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Widget _buildRekomendasiCard() {
    return AnimatedSwitcher(
      duration: Duration(milliseconds: 500),
      child: _obatRekomendasi == null
          ? SizedBox.shrink()
          : Center(
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Rekomendasi Obat:',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blueAccent,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ListView.builder(
                        shrinkWrap: true,
                        itemCount: _obatRekomendasi!.length,
                        itemBuilder: (context, index) {
                          final item = _obatRekomendasi![index];
                          return ListTile(
                            leading: Icon(Icons.medical_services,
                                color: Colors.blueAccent),
                            title: Text(
                              item['obat'],
                              style: GoogleFonts.poppins(
                                  fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                            subtitle: Text(
                              'Probabilitas: ${(item['probabilitas'] * 100).toStringAsFixed(2)}%',
                              style: GoogleFonts.poppins(fontSize: 14),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        title: Text(
          'Rekomendasi Obat',
          style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Masukkan Keluhan Anda:',
                style: GoogleFonts.poppins(fontSize: 18)),
            const SizedBox(height: 10),
            TextField(
              controller: _keluhanController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Contoh: pusing, demam, batuk...',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _dapatkanRekomendasi,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                child: _isLoading
                    ? CircularProgressIndicator(color: Colors.white)
                    : Text(
                        'Cari Rekomendasi',
                        style: GoogleFonts.poppins(
                            fontSize: 16, color: Colors.white),
                      ),
              ),
            ),
            const SizedBox(height: 30),
            _buildRekomendasiCard(),
          ],
        ),
      ),
    );
  }
}
