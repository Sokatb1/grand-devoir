import 'package:flutter/material.dart';
import 'package:grand_devoir/models/Book.dart';

class BookDetails extends StatelessWidget {
  final Book book;
  const BookDetails({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(centerTitle: true, title: Text(book.titre)));
  }
}
