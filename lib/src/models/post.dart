import 'comment.dart';

class Post {
  final int id;
  final String author;
  final String avatarUrl;
  final String imageUrl;
  final String caption;
  final String timeAgo;
  final String location;
  final int likes;
  final List<Comment> comments;

  const Post({
    required this.id,
    required this.author,
    required this.avatarUrl,
    required this.imageUrl,
    required this.caption,
    required this.timeAgo,
    required this.location,
    required this.likes,
    this.comments = const [],
  });
}
