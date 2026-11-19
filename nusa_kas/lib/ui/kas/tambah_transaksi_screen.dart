import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../domain/models/transaksi.dart';
import 'kas_view_model.dart';

const keteranganFieldKey = Key('keterangan_field');
const nominalFieldKey = Key('nominal_field');
const jenisFieldKey = Key('jenis_field');
const jenisPemasukanKey = Key('jenis_pemasukan');
const jenisPengeluaranKey = Key('jenis_pengeluaran');
const tombolSimpanKey = Key('tombol_simpan');

class TambahTransaksiScreen extends StatefulWidget {
  const TambahTransaksiScreen({super.key, required this.viewModel});

  final KasViewModel viewModel;

  @override
  State<TambahTransaksiScreen> createState() => _TambahTransaksiScreenState();
}

class _TambahTransaksiScreenState extends State<TambahTransaksiScreen> {
  final _formKey = GlobalKey<FormState>();
  final _keteranganController = TextEditingController();
  final _nominalController = TextEditingController();
  JenisTransaksi _jenis = JenisTransaksi.pemasukan;

  @override
  void dispose() {
    _keteranganController.dispose();
    _nominalController.dispose();
    super.dispose();
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) return;

    final nominal = int.parse(_nominalController.text);
    final error = widget.viewModel.tambah(
      keterangan: _keteranganController.text.trim(),
      nominal: nominal,
      jenis: _jenis,
    );
    if (error != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error)));
      return;
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF087F68);
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F6),
      appBar: AppBar(title: const Text('Tambah Transaksi')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFE5F2EF),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                children: [
                  Icon(Icons.edit_note_rounded, color: primary, size: 30),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Catat transaksi',
                          style: TextStyle(
                            color: Color(0xFF1F302D),
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Simpan pemasukan atau pengeluaran kasmu.',
                          style: TextStyle(
                            color: Color(0xFF71807C),
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Detail transaksi',
              style: TextStyle(
                color: Color(0xFF263632),
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              key: keteranganFieldKey,
              controller: _keteranganController,
              decoration: const InputDecoration(
                labelText: 'Keterangan',
                prefixIcon: Icon(Icons.notes_rounded),
                hintText: 'Contoh: Iuran bulanan',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                  borderSide: BorderSide(color: Color(0xFFE2EAE7)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                  borderSide: BorderSide(color: Color(0xFFE2EAE7)),
                ),
              ),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Keterangan wajib diisi'
                  : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: nominalFieldKey,
              controller: _nominalController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'Nominal',
                prefixIcon: Icon(Icons.payments_outlined),
                prefixText: 'Rp ',
                hintText: '0',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                  borderSide: BorderSide(color: Color(0xFFE2EAE7)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                  borderSide: BorderSide(color: Color(0xFFE2EAE7)),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Nominal wajib diisi';
                }
                final nominal = int.tryParse(value);
                if (nominal == null || nominal <= 0) {
                  return 'Nominal harus lebih dari nol';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<JenisTransaksi>(
              key: jenisFieldKey,
              initialValue: _jenis,
              decoration: const InputDecoration(
                labelText: 'Jenis Transaksi',
                prefixIcon: Icon(Icons.swap_vert_rounded),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                  borderSide: BorderSide(color: Color(0xFFE2EAE7)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                  borderSide: BorderSide(color: Color(0xFFE2EAE7)),
                ),
              ),
              items: const [
                DropdownMenuItem(
                  key: jenisPemasukanKey,
                  value: JenisTransaksi.pemasukan,
                  child: Text('Pemasukan'),
                ),
                DropdownMenuItem(
                  key: jenisPengeluaranKey,
                  value: JenisTransaksi.pengeluaran,
                  child: Text('Pengeluaran'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => _jenis = value);
                }
              },
            ),
            const SizedBox(height: 28),
            SizedBox(
              height: 54,
              child: FilledButton.icon(
                key: tombolSimpanKey,
                onPressed: _simpan,
                icon: const Icon(Icons.check_rounded),
                label: const Text(
                  'Simpan transaksi',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
