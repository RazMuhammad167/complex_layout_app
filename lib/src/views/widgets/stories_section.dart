import 'package:flutter/material.dart';

import '../../models/story.dart';

class StoriesSection extends StatelessWidget {
  final List<Story> stories;
  final int selectedIndex;
  final ValueChanged<int> onStoryTap;

  const StoriesSection({
    super.key,
    required this.stories,
    required this.selectedIndex,
    required this.onStoryTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: stories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final story = stories[index];
          final isActive = index == selectedIndex;
          return GestureDetector(
            onTap: () => onStoryTap(index),
            child: Column(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: isActive
                          ? const [Color(0xFF7C5DFF), Color(0xFFFF6FB5)]
                          : const [Color(0xFFE0E0E0), Color(0xFFF5F5F5)],
                    ),
                  ),
                  child: CircleAvatar(
                    radius: 32,
                    backgroundColor: Colors.white,
                    backgroundImage: NetworkImage(story.imageUrl),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  story.user,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
