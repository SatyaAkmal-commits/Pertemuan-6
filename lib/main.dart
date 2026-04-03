import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: BookListScreen(),
  ));
}

class BookListScreen extends StatelessWidget {
  const BookListScreen({super.key}); // Ditambahkan constructor key

  final List<Map<String, String>> books = const [
    {
      'title':
          'Pemanfaatan Big Data Pipeline untuk Analisis Faktor Keuntungan Film dan Prediksi Pendapatan Global Berbasis Metadata TMDB',
      'author': 'Satya Akmal Dzaki Muammar',
      'description': 'Artikel tentang pemanfaatan Big Data Pipeline',
      'pdfPath': 'assets/book1.pdf'
    },
    {
      'title':
          'Pengembangan Media Edukasi Gizi Nutriplay Serta Pengaruhnya Terhadap Perilaku Tentang Gizi Seimbang Siswa Sekolah Dasar',
      'author': 'Fikri Khair Naqli',
      'description': 'Artikel tentang pengembangan media edukasi gizi',
      'pdfPath': 'assets/book2.pdf'
    },
    {
      'title':
          'INTEGRASI APLIKASI MOBILE EDUKASI GIZI BAYI SEBAGAI INOVASI TEKNOLOGI EDUKASI DALAM SISTEM INFORMASI GIZI UNTUK MENDUKUNG KETAHANAN NASIONAL',
      'author': 'Abid Taufiqur Rohman',
      'description': 'Artikel tentang integrasi aplikasi mobile edukasi gizi',
      'pdfPath': 'assets/book3.pdf'
    },
    {
      'title':
          'Pengembangan Child Health Literacy Berbasis Website Di Puskesmas Puyung',
      'author': 'Hafsah Widianty',
      'description': 'Artikel tentang pengembangan literasi kesehatan anak',
      'pdfPath': 'assets/book4.pdf'
    },
    {
      'title':
          'Edukasi Pemenuhan Gizi Dalam Upaya Pencegahan Stunting Pada Balita Di Kelurahan Melong',
      'author': 'Adi Tikka Herawati',
      'description': 'Artikel tentang edukasi pemenuhan gizi',
      'pdfPath': 'assets/book5.pdf'
    },
    {
      'title': 'A Survey on Big Data in the Media and Entertainment Industry',
      'author': 'Nurhayati',
      'description':
          'Review of big data applications in media and entertainment.',
      'pdfPath': 'assets/book6.pdf'
    },
    {
      'title':
          'Analisis Multivariat Korelasi Antara Durasi Film, Rating, dan Keuntungan Box Office Di Marvel Cinematic Universe',
      'author': 'WIcaksono Yulianto',
      'description': 'Artikel tentang analisis multivariat korelasi',
      'pdfPath': 'assets/book7.pdf'
    },
    {
      'title':
          'Penerapan Teknologi IWEB-AR: Imersif Website Berbasis Augmented Reality (AR) dalam Media Untuk Pencegahan Dan Penanganan Anemia Gizi Besi (AGB) Pada Remaja Putri',
      'author': 'Dian Kartika Sari',
      'description':
          'Intervention study on the application of IWEB-AR technology.',
      'pdfPath': 'assets/book8.pdf'
    },
    {
      'title':
          'ANALISIS KOMPARATIF EFEKTIVITAS PIPELINE DATA CLEANING BERBASIS ATURAN DAN LEMMATISASI UNTUK KLASIFIKASI SENTIMEN',
      'author': 'Ahmad Fauzidan',
      'description':
          'Article about comparative analysis of data cleaning pipelines.',
      'pdfPath': 'assets/book9.pdf'
    },
    {
      'title':
          'Enhancing mHealth Applications through User-Centred Design: A Conceptual Framework for Improved Healthcare Accessibility and User Experience',
      'author': 'Abdul Hapes',
      'description': 'Article about enhancing mHealth applications.',
      'pdfPath': 'assets/book10.pdf'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book List')),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.book),
            title: Text(books[index]['title']!),
            subtitle: Text(books[index]['author']!),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BookDetailScreen(
                    title: books[index]['title']!,
                    author: books[index]['author']!,
                    description: books[index]['description']!,
                    pdfPath: books[index]['pdfPath']!,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class BookDetailScreen extends StatelessWidget {
  final String title;
  final String author;
  final String description;
  final String pdfPath;

  const BookDetailScreen({
    super.key,
    required this.title,
    required this.author,
    required this.description,
    required this.pdfPath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Title: $title',
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Author: $author',
                style:
                    const TextStyle(fontSize: 18, fontStyle: FontStyle.italic)),
            const SizedBox(height: 12),
            const Text('Description:',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(description),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Back'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ReadingBookFile(
                      pdfPath: pdfPath,
                    ),
                  ),
                );
              },
              child: const Text('Read the book'),
            ),
          ],
        ),
      ),
    );
  }
}

class ReadingBookFile extends StatelessWidget {
  final String pdfPath;

  const ReadingBookFile({super.key, required this.pdfPath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Read Book')),
      body: SfPdfViewer.asset(pdfPath),
    );
  }
}
