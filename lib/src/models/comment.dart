class Comment {
  final String author;
  final String text;
  final String timeAgo;
  final List<Comment> replies;

  const Comment({
    required this.author,
    required this.text,
    required this.timeAgo,
    this.replies = const [],
  });
}
