import 'package:flutter/material.dart';

import '../models/comment.dart';
import '../models/post.dart';
import '../models/story.dart';

class FeedViewModel extends ChangeNotifier {
  final List<Story> stories = const [
    Story(
      title: 'Mountain Hike',
      imageUrl:
          'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=600&q=80',
      user: 'Aria',
      timeAgo: '2m ago',
    ),
    Story(
      title: 'City Lights',
      imageUrl:
          'https://images.unsplash.com/photo-1469474968028-56623f02e42e?auto=format&fit=crop&w=600&q=80',
      user: 'Noah',
      timeAgo: '15m ago',
    ),
    Story(
      title: 'Cozy Workspace',
      imageUrl:
          'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?auto=format&fit=crop&w=600&q=80',
      user: 'Lina',
      timeAgo: '33m ago',
    ),
    Story(
      title: 'Sunrise Surf',
      imageUrl:
          'https://images.unsplash.com/photo-1469474968028-56623f02e42e?auto=format&fit=crop&w=600&q=80',
      user: 'Sahil',
      timeAgo: '1h ago',
    ),
  ];

  final List<Post> posts = const [
    Post(
      id: 1,
      author: 'Maya Patel',
      avatarUrl:
          'https://images.unsplash.com/photo-1544723795-3fb6469f5b39?auto=format&fit=crop&w=200&q=80',
      imageUrl:
          'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=900&q=80',
      caption: 'Exploring the calm of misty trails and layered light.',
      location: 'Himalayan foothills',
      timeAgo: '3h ago',
      likes: 128,
      comments: [
        Comment(
          author: 'Kiran Shah',
          text: 'This layout is fire ',
          timeAgo: '1h ago',
          replies: [
            Comment(
              author: 'Maya Patel',
              text: 'Thanks! Spent a whole night layering these cards.',
              timeAgo: '50m ago',
            ),
            Comment(
              author: 'Noah Fields',
              text: 'Loving the gradients on the story tiles.',
              timeAgo: '48m ago',
            ),
          ],
        ),
        Comment(
          author: 'Lena Ortiz',
          text: 'Can feel the fresh air through the screen.',
          timeAgo: '55m ago',
        ),
      ],
    ),
    Post(
      id: 2,
      author: 'Elias Long',
      avatarUrl:
          'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=200&q=80',
      imageUrl:
          'https://images.unsplash.com/photo-1498050108023-c5249f4df085?auto=format&fit=crop&w=900&q=80',
      caption: 'Studio evenings demand neon reflections and slow beats.',
      location: 'Brooklyn Studio',
      timeAgo: '5h ago',
      likes: 212,
      comments: [
        Comment(
          author: 'Sophie James',
          text: 'Need that soundproof booth ASAP.',
          timeAgo: '2h ago',
          replies: [
            Comment(
              author: 'Elias Long',
              text: 'Almost there! The new layout makes it feel wide open.',
              timeAgo: '1h ago',
            ),
          ],
        ),
        Comment(
          author: 'Lina Hart',
          text: 'Tell me about that moody lighting!',
          timeAgo: '3h ago',
        ),
      ],
    ),
    Post(
      id: 3,
      author: 'Priya Murray',
      avatarUrl:
          'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=200&q=80',
      imageUrl:
          'https://images.unsplash.com/photo-1469474968028-56623f02e42e?auto=format&fit=crop&w=900&q=80',
      caption: 'Notes from the cafe where the new UI was born.',
      location: 'Lisbon, Portugal',
      timeAgo: '7h ago',
      likes: 189,
      comments: [
        Comment(
          author: 'Leo Anders',
          text: 'You always pick the coziest spots.',
          timeAgo: '4h ago',
          replies: [
            Comment(
              author: 'Priya Murray',
              text: "You should visit next time I'm there!",
              timeAgo: '3h ago',
            ),
          ],
        ),
        Comment(
          author: 'Juno Park',
          text: 'That nested layout still blows my mind.',
          timeAgo: '3h ago',
        ),
      ],
    ),
  ];

  final Map<int, bool> _commentsExpanded = {};
  int _selectedStoryIndex = 0;

  bool isCommentsExpanded(int postId) => _commentsExpanded[postId] ?? false;

  int get selectedStoryIndex => _selectedStoryIndex;

  void toggleComments(int postId) {
    _commentsExpanded[postId] = !(_commentsExpanded[postId] ?? false);
    notifyListeners();
  }

  void selectStory(int index) {
    final safeIndex = index.clamp(0, stories.length - 1);
    if (safeIndex != _selectedStoryIndex) {
      _selectedStoryIndex = safeIndex;
      notifyListeners();
    }
  }
}
