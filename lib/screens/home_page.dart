import 'package:flutter/material.dart';
// Pastikan file ini ada di folder lib/models/
import '../models/book_model.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Jika masih error di bagian 'const', hapus kata kunci 'const' di depan List
  static final List<Book> books = [
    const Book(
        "Atomic Habits",
        "James Clear",
        "Cara mudah membangun kebiasaan baik.",
        "https://m.media-amazon.com/images/I/91bYsX41DVL.jpg"
    ),
    const Book(
        "Deep Work",
        "Cal Newport",
        "Fokus di dunia yang penuh gangguan.",
        "https://m.media-amazon.com/images/I/417SbaP932L._AC_SY1000_.jpg"
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Katalog Buku"),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: books.length,
        itemBuilder: (context, index) {
          final book = books[index];
          return Card(
            elevation: 2, // Tambahkan sedikit bayangan agar menarik
            margin: const EdgeInsets.only(bottom: 12),
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                child: const Icon(Icons.book),
              ),
              title: Text(
                  book.title,
                  style: const TextStyle(fontWeight: FontWeight.bold)
              ),
              subtitle: Text(book.author),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16), // Ikon lebih modern
              onTap: () {
                // Navigasi ke DetailPage
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(book: book),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}