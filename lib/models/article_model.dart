class Article {
  final String id;
  final String title;
  final String body;
  final String imageUrl;

  Article({
    required this.id,
    required this.title,
    required this.body,
    required this.imageUrl,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json['id'] ?? '',
      title: json['title'] ?? 'Untitled',
      body: json['body'] ?? 'No description available.',
      imageUrl: json['imageUrl'] ?? '',
    );
  }
}
