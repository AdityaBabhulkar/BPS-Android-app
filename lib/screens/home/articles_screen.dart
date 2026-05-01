import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../services/firestore_service.dart';
import 'article_details_screen.dart';

class ArticlesScreen extends StatelessWidget {
  final String categoryId;
  final String title;

  ArticlesScreen({
    super.key,
    required this.categoryId,
    required this.title,
  });

  final FirestoreService _firestoreService = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: StreamBuilder<QuerySnapshot>(
        stream: _firestoreService.getArticlesByCategory(categoryId),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final articles = snapshot.data!.docs;

          if (articles.isEmpty) {
            return const Center(child: Text("No articles available"));
          }

          return ListView.builder(
            itemCount: articles.length,
            itemBuilder: (context, index) {
              final article = articles[index];

              return ListTile(
                title: Text(article['title']),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ArticleDetailsScreen(
                        title: article['title'],
                        content: article['content'],
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
