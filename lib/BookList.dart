import 'package:flutter/material.dart';
import 'package:grand_devoir/book.details.dart';
import 'package:grand_devoir/models/Book.dart';

class BookList extends StatefulWidget {
  const BookList({super.key});

  @override
  State<BookList> createState() => _BookListState();
}

class _BookListState extends State<BookList> {
  List<Book> Books = [
    Book("Harry Potter", "J.K. Rowling", "assets/images/harryPotter.jpeg"),
    Book(
      "Dragon Ball Z",
      "Akira Toriyama",
      "assets/images/dragon-ball-z-cycle-1-1-glenat.jpg",
    ),
    Book(
      "The Witcher : The Last Wish",
      "Andrzej Sapkowski",
      "assets/images/the witcher.jpg.",
    ),

    Book(
      "Naruto Shippuden",
      "Masashi Kishimoto",
      "assets/images/naruto shippuden.jpeg",
    ),

    Book("Berserk", "Kentaro Miura", "assets/images/berserk.jpeg"),

    Book("Sword art online", "Reki Kawahara", "assets/images/sao.jpeg"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Liste de contact")),
      body: ListView.builder(
        itemCount: Books.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => BookDetails(book: Books[index]),
                ),
              );
            },
            child: Card(
              elevation: 10,
              child: ListTile(
                leading: Image.network(Books[index].urlUrl),
                title: Text(Books[index].titre),
                subtitle: Text(Books[index].auteur),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget content() {
    return Center(
      child: Container(
        child: ElevatedButton(onPressed: () {}, child: Text("Log OUt")),
      ),
    );
  }
}
