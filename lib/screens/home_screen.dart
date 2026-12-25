import 'package:flutter/material.dart';

import '../config.dart';
import '../models/book.dart';
import 'add_screen.dart';
import 'detail_screen.dart';

/// Home: shows the reading log and owns the list of books.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Book> _books = [];

  Future<void> _openAdd() async {
    final book = await Navigator.push<Book>(
      context,
      MaterialPageRoute(builder: (_) => const AddScreen()),
    );
    if (!mounted) return;
    if (book == null) return; // Back was pressed, so nothing is added.
    setState(() => _books.add(book));
  }

  Future<void> _openDetail(Book book) async {
    final finished = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(book: book)),
    );
    if (!mounted) return;
    if (finished != true) return;
    setState(() => book.finished = true);
  }

  Widget _bookRow(Book book) {
    return InkWell(
      onTap: () => _openDetail(book),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            CircleAvatar(child: Text('${book.pages}')),
            const SizedBox(width: 12),
            // Expanded lets a long title wrap instead of overflowing.
            Expanded(
              child: Text(
                book.title,
                style: TextStyle(
                  decoration: book.finished
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Icon(book.finished ? Icons.check_circle : Icons.menu_book),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final done = _books.where((b) => b.finished).length;
    return Scaffold(
      appBar: AppBar(title: const Text('บันทึกการอ่าน · $studentId')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text('อ่านจบ $done/${_books.length} เล่ม'),
          ),
          Expanded(
            child: _books.isEmpty
                ? const Center(
                    child: Text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'),
                  )
                : ListView.builder(
                    itemCount: _books.length,
                    itemBuilder: (context, i) => _bookRow(_books[i]),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAdd,
        child: const Icon(Icons.add),
      ),
    );
  }
}