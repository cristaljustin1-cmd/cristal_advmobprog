class Article {
  final int userId;
  final int id;
  final String title;
  final String body;

  Article({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      userId: json['user_id'] ?? json['userId'] ?? 0, // handle both APIs
      id: json['id'],
      title: json['title'] ?? '',
      body: json['body'] ?? '',
    );
  }
}
