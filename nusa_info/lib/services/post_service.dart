import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/post.dart';

class PostService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  static const List<Map<String, dynamic>> _campusPosts = [
    {
      'id': 1,
      'userId': 101,
      'title': 'Pendaftaran Asisten Lab Komputer',
      'body':
          'Mahasiswa Teknik Informatika dapat mendaftar sebagai asisten laboratorium komputer untuk semester ganjil. Kirim CV dan transkrip nilai ke asistenlab.kampus@gmail.com sebelum 20 Juli 2026.',
    },
    {
      'id': 2,
      'userId': 102,
      'title': 'Jadwal Kuliah Online Minggu Ini',
      'body':
          'Kegiatan perkuliahan daring akan dilaksanakan sesuai jadwal terbaru. Mahasiswa diwajibkan mengecek LMS dan memastikan koneksi internet stabil agar tidak tertinggal materi. hubungi akademik.kampus@gmail.com untuk bantuan.',
    },
    {
      'id': 3,
      'userId': 103,
      'title': 'Pengumuman Ujian Tengah Semester',
      'body':
          'Ujian tengah semester akan dimulai pada 8 Agustus 2026. Ruang ujian dan daftar peserta dapat dilihat di portal kampus. Pertanyaan dapat dikirim ke ujian.kampus@gmail.com.',
    },
    {
      'id': 4,
      'userId': 104,
      'title': 'Pendaftaran UKM Kampus Dibuka',
      'body':
          'Seluruh mahasiswa baru dan lama dapat mendaftar UKM melalui form online. Dapatkan pengalaman organisasi dan pengembangan soft skill bersama teman-teman kampus. email: organisasi.kampus@gmail.com.',
    },
    {
      'id': 5,
      'userId': 105,
      'title': 'Rapat Pembina Organisasi Mahasiswa',
      'body':
          'Rapat koordinasi antara pembina organisasi mahasiswa dan ketua unit akan dilaksanakan di Gedung A lantai 2 pada Jumat, 16 Juli 2026 pukul 09.00. Konfirmasi ke ormawa.kampus@gmail.com.',
    },
  ];

  static const Map<int, List<Map<String, dynamic>>> _campusComments = {
    1: [
      {
        'email': 'mahasiswa.akademik@gmail.com',
        'body': 'Informasinya sangat jelas. Terima kasih atas pengumuman ini.',
      },
      {
        'email': 'hmj.informatika@gmail.com',
        'body': 'Kami akan membantu mensosialisasikan pendaftaran ke seluruh mahasiswa.',
      },
    ],
    2: [
      {
        'email': 'dosen.pengampu@gmail.com',
        'body': 'Silakan cek LMS setiap hari untuk materi terbaru dan tugas yang akan masuk.',
      },
      {
        'email': 'helpdesk.kampus@gmail.com',
        'body': 'Tim helpdesk siap membantu jika ada kendala saat mengikuti kuliah daring.',
      },
    ],
    3: [
      {
        'email': 'admin.kampus@gmail.com',
        'body': 'Pastikan Anda membawa kartu mahasiswa saat mengikuti ujian.',
      },
      {
        'email': 'mahasiswa.ti@gmail.com',
        'body': 'Mohon agar jadwal ruang ujian diperiksa ulang untuk menghindari kekeliruan.',
      },
    ],
    4: [
      {
        'email': 'sekretariat.ukm@gmail.com',
        'body': 'Pendaftaran dibuka hingga 25 Juli 2026. Jangan lewatkan kesempatan ini.',
      },
      {
        'email': 'student.affairs@gmail.com',
        'body': 'Silakan unduh form pendaftaran dari portal resmi kampus.',
      },
    ],
    5: [
      {
        'email': 'bpm.kampus@gmail.com',
        'body': 'Rapat ini penting untuk sinkronisasi program kerja organisasi mahasiswa.',
      },
      {
        'email': 'ketua.ormawa@gmail.com',
        'body': 'Kehadiran seluruh pengurus diharapkan tepat waktu agar rapat berjalan lancar.',
      },
    ],
  };

  Future<List<Post>> fetchPosts() async {
    return _campusPosts.map((item) => Post.fromJson(item)).toList();
  }

  Future<Post> fetchPostById(int id) async {
    final post = _campusPosts.firstWhere(
      (item) => item['id'] == id,
      orElse: () => throw const FormatException('Pengumuman tidak ditemukan.'),
    );

    return Post.fromJson(post);
  }

  Future<List<Map<String, dynamic>>> fetchCommentsForPost(int postId) async {
    return List<Map<String, dynamic>>.from(_campusComments[postId] ?? const []);
  }

  Future<Post> createPost({required String title, required String body}) async {
    final uri = Uri.parse('$_baseUrl/posts');
    final payload = {'title': title, 'body': body, 'userId': 1};

    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode(payload),
    );

    _checkStatusCode(response, expectedStatusCode: 201);

    final decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Format data yang dibuat tidak valid.');
    }

    return Post.fromJson(decoded);
  }

  void _checkStatusCode(
    http.Response response, {
    int expectedStatusCode = 200,
  }) {
    if (response.statusCode != expectedStatusCode) {
      throw Exception(
        'Request gagal dengan status ${response.statusCode}: ${response.body}',
      );
    }
  }
}
