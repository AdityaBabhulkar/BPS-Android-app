import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../../models/category_model.dart';
import '../../services/firestore_service.dart';
import 'article_details_screen.dart';

class CategoryDetailScreen extends StatelessWidget {
  final CategoryModel category;
  final FirestoreService _firestoreService = FirestoreService();

  CategoryDetailScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(category.title),
        backgroundColor: category.color,
        foregroundColor: Colors.white,
        actions: [
// IconButton(
          //   icon: const Icon(Icons.refresh),
          //   tooltip: 'Refresh Content',
          //   onPressed: () async {
          //     ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Updating articles...')));
          //     await _firestoreService.seedArticles();
          //   },
          // )
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: category.color.withValues(alpha: 0.1),
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(32)),
            ),
            child: Column(
              children: [
                Icon(category.icon, size: 64, color: category.color),
                const SizedBox(height: 16),
                Text(
                  'Welcome to ${category.title} Section',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: category.color,
                        fontWeight: FontWeight.bold,
                      ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: _firestoreService.getArticlesByCategory(category.id),
              builder: (context, snapshot) {
                 if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                final articles = snapshot.data?.docs ?? [];

                if (articles.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("No articles found in this category"),
                        const SizedBox(height: 16),
// ElevatedButton.icon(
                        //   onPressed: () async {
                        //     await _firestoreService.seedArticles();
                        //   },
                        //   icon: const Icon(Icons.cloud_upload),
                        //   label: const Text("Seed Articles"),
                        // ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: articles.length,
                  itemBuilder: (context, index) {
                    final articleData = articles[index].data() as Map<String, dynamic>;
                    final title = articleData['title'] ?? 'No Title';
                    final content = articleData['content'] ?? 'No Content';
                    final imageUrl = articleData['imageUrl'] as String?;

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      elevation: 2,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundImage: imageUrl != null ? NetworkImage(imageUrl) : null,
                          backgroundColor: category.color.withValues(alpha: 0.1),
                          child: imageUrl == null ? Icon(Icons.description, color: category.color) : null,
                        ),
                        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ArticleDetailsScreen(
                                title: title,
                                content: content,
                                imageUrl: imageUrl,
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
