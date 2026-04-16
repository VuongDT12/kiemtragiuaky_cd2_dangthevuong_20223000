class News {
  final int id;
  final String title;
  final String body;
  final String imageUrl;
  final DateTime date;
  bool isFavorite;

  News({
    required this.id,
    required this.title,
    required this.body,
    required this.imageUrl,
    required this.date,
    this.isFavorite = false,
  });

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      id: json['id'],
      title: json['title'],
      body: json['body'],
      // JSONPlaceholder doesn't have images, using random ones
      imageUrl: 'https://picsum.photos/seed/${json['id']}/400/200',
      date: DateTime.now().subtract(Duration(days: json['id'])),
    );
  }
}
