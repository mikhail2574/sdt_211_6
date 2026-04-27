abstract class LibraryItem {
  final String title;
  bool isBorrowed;

  LibraryItem({required this.title, this.isBorrowed = false});

  String info();
}

class Book extends LibraryItem {
  final String author;
  final int pages;

  Book({
    required super.title,
    required this.author,
    required this.pages,
    super.isBorrowed,
  });

  @override
  String info() {
    return 'Book by $author, $pages pages';
  }
}

class Magazine extends LibraryItem {
  final String publisher;
  final int issue;

  Magazine({
    required super.title,
    required this.publisher,
    required this.issue,
    super.isBorrowed,
  });

  @override
  String info() {
    return 'Magazine issue $issue by $publisher';
  }
}
