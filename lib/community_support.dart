import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CommunityPage extends StatefulWidget {
  const CommunityPage({super.key});

  @override
  State<CommunityPage> createState() => _CommunityPageState();
}

class _CommunityPageState extends State<CommunityPage> {
  final String currentUser = "Mayuri Jadhav"; // dummy user
  final CollectionReference postsCollection =
      FirebaseFirestore.instance.collection('community_posts');

  @override
  void initState() {
    super.initState();
    _addInitialPosts(); // Add hardcoded posts if none exist
  }

  Future<void> _addInitialPosts() async {
    final snapshot = await postsCollection.get();
    if (snapshot.docs.isEmpty) {
      await postsCollection.add({
        'author': "Anjali Bhatade",
        'content':
            "🧘‍♀️ I’ve been attending yoga sessions for 3 weeks—it’s helping me stay calm.",
        'timestamp': DateTime.now(),
        'likes': 4,
        'category': "Overthinking",
        'comments': [],
      });
      await postsCollection.add({
        'author': "Nandini Doke",
        'content':
            "💚 Remember: It's okay to not be okay. Seeking help is strength.",
        'timestamp': DateTime.now(),
        'likes': 6,
        'category': "Self-Care",
        'comments': [],
      });
    }
  }

  Future<void> _createPost(String content, String category) async {
    await postsCollection.add({
      'author': currentUser,
      'content': content,
      'timestamp': DateTime.now(),
      'likes': 0,
      'category': category,
      'comments': [],
    });
  }

  Future<void> _addComment(String postId, String commentText) async {
    final postDoc = postsCollection.doc(postId);
    final snapshot = await postDoc.get();
    if (snapshot.exists) {
      List comments = snapshot['comments'] ?? [];
      comments.add({
        'author': currentUser,
        'content': commentText,
        'timestamp': DateTime.now().toIso8601String(),
      });
      await postDoc.update({'comments': comments});
    }
  }

  Future<void> _toggleLike(String postId, int likes) async {
    final postDoc = postsCollection.doc(postId);
    await postDoc.update({'likes': likes + 1});
  }

  void _showCreatePostDialog() {
    final TextEditingController contentController = TextEditingController();
    final TextEditingController categoryController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Create New Post"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: contentController,
              decoration: InputDecoration(hintText: "Write something..."),
            ),
            SizedBox(height: 10),
            TextField(
              controller: categoryController,
              decoration: InputDecoration(hintText: "Category (e.g., Self-Care)"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              if (contentController.text.trim().isNotEmpty &&
                  categoryController.text.trim().isNotEmpty) {
                await _createPost(
                    contentController.text.trim(), categoryController.text.trim());
                Navigator.pop(context);
              }
            },
            child: Text("Post"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE9F5E1),
      appBar: AppBar(
        title: const Text("Community Support", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF04454E),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: postsCollection.orderBy('timestamp', descending: true).snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

          final posts = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: posts.length,
            itemBuilder: (context, index) {
              final post = posts[index];
              return PostCard(
                postId: post.id,
                author: post['author'],
                content: post['content'],
                category: post['category'],
                likes: post['likes'],
                comments: List<Map<String, dynamic>>.from(post['comments'] ?? []),
                onLike: () => _toggleLike(post.id, post['likes']),
                onComment: (text) => _addComment(post.id, text),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showCreatePostDialog,
        backgroundColor: const Color(0xFF04454E),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class PostCard extends StatefulWidget {
  final String postId;
  final String author;
  final String content;
  final String category;
  final int likes;
  final List<Map<String, dynamic>> comments;
  final VoidCallback onLike;
  final Function(String) onComment;

  const PostCard({
    super.key,
    required this.postId,
    required this.author,
    required this.content,
    required this.category,
    required this.likes,
    required this.comments,
    required this.onLike,
    required this.onComment,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool showComments = false;
  final TextEditingController commentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.teal,
                  child: Text(widget.author[0].toUpperCase(),
                      style: const TextStyle(color: Colors.white)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.author,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                      Text(widget.category,
                          style: const TextStyle(
                              fontSize: 13, color: Colors.grey)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(widget.content, style: const TextStyle(fontSize: 15)),
            const SizedBox(height: 12),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.favorite, color: Colors.pink),
                  onPressed: widget.onLike,
                ),
                Text("${widget.likes} likes"),
                const SizedBox(width: 20),
                IconButton(
                  icon: const Icon(Icons.comment, color: Colors.grey),
                  onPressed: () {
                    setState(() {
                      showComments = !showComments;
                    });
                  },
                ),
                Text("${widget.comments.length} comments"),
              ],
            ),
            if (showComments) ...[
              const SizedBox(height: 8),
              TextField(
                controller: commentController,
                decoration: InputDecoration(
                  hintText: "Write a comment...",
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.send, color: Colors.teal),
                    onPressed: () {
                      if (commentController.text.trim().isNotEmpty) {
                        widget.onComment(commentController.text.trim());
                        commentController.clear();
                      }
                    },
                  ),
                ),
              ),
              const SizedBox(height: 8),
              ...widget.comments.map((comment) => ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.grey[400],
                      child: Text(comment['author'][0].toUpperCase()),
                    ),
                    title: Text(comment['author']),
                    subtitle: Text(comment['content']),
                  )),
            ]
          ],
        ),
      ),
    );
  }
}
