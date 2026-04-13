import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_models/feed_view_model.dart';
import '../widgets/post_card.dart';
import '../widgets/story_viewer.dart';
import '../widgets/stories_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<FeedViewModel>();
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Complex Layout Feed'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black87,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return RefreshIndicator(
            onRefresh: () async => Future.delayed(const Duration(milliseconds: 500)),
            child: ListView(
              padding: const EdgeInsets.only(top: kToolbarHeight + 8, bottom: 24),
              physics: const BouncingScrollPhysics(),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Stories & highlights',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
                StoryViewer(
                  stories: viewModel.stories,
                  initialIndex: viewModel.selectedStoryIndex,
                  onPageChanged: viewModel.selectStory,
                ),
                const SizedBox(height: 12),
                StoriesSection(
                  stories: viewModel.stories,
                  selectedIndex: viewModel.selectedStoryIndex,
                  onStoryTap: viewModel.selectStory,
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Home Feed',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
                const SizedBox(height: 8),
                ...viewModel.posts.map(
                  (post) => PostCard(
                    post: post,
                    commentsExpanded: viewModel.isCommentsExpanded(post.id),
                    onToggleComments: () => viewModel.toggleComments(post.id),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
