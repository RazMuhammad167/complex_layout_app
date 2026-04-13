import 'package:flutter/material.dart';

import '../../models/comment.dart';

class CommentSection extends StatelessWidget {
  final List<Comment> comments;
  final bool expanded;

  const CommentSection({
    super.key,
    required this.comments,
    required this.expanded,
  });

  List<Comment> get _visibleComments {
    if (expanded || comments.length <= 2) {
      return comments;
    }
    return comments.sublist(0, 2);
  }

  @override
  Widget build(BuildContext context) {
    if (comments.isEmpty) return const SizedBox.shrink();

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _visibleComments.length,
      itemBuilder: (context, index) {
        final comment = _visibleComments[index];
        return Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 14,
                    backgroundColor: Colors.grey.shade200,
                    foregroundImage: NetworkImage(
                      'https://images.unsplash.com/photo-1504593811423-6dd665756598?auto=format&fit=crop&w=200&q=80',
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: comment.author,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          TextSpan(
                            text: '  ${comment.text}',
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 44.0, top: 4),
                child: Text(
                  comment.timeAgo,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              if (comment.replies.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 6.0, left: 32),
                  child: ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: comment.replies.length,
                    itemBuilder: (context, replyIndex) {
                      final reply = comment.replies[replyIndex];
                      return Padding(
                        padding: const EdgeInsets.only(top: 6.0),
                        child: Row(
                          children: [
                            const Icon(Icons.subdirectory_arrow_right,
                                size: 16, color: Colors.grey),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: reply.author,
                                      style:
                                          const TextStyle(fontWeight: FontWeight.w600),
                                    ),
                                    TextSpan(text: ' ${reply.text}'),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
