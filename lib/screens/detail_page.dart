import 'package:flutter/material.dart';
import '../models/book_model.dart';

class DetailPage extends StatelessWidget {
  final Book book;
  const DetailPage({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Buku")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                height: 200, width: 140,
                decoration: BoxDecoration(
                  color: Colors.indigo.shade50,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
                ),
                child: const Icon(Icons.image, size: 50, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 24),
            Text(book.title, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
            Text("oleh ${book.author}", style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.grey)),
            const Divider(height: 40),
            const Text("Sinopsis", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(book.description),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Kembali ke Katalog"),
              ),
            )
          ],
        ),
      ),
    );
  }
}