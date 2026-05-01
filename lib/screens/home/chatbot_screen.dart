import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _messages = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _fetchKnowledgeBase();
    setState(() {
      _messages.add({
        'sender': 'bot',
        'text': 'नमस्ते! मैं आपकी कैसे मदद कर सकता हूँ?'
      });
    });
  }

  List<Map<String, dynamic>> _knowledgeBase = [];

  Future<void> _fetchKnowledgeBase() async {
    try {
      final snapshot = await FirebaseFirestore.instance.collection('knowledge').get();
      List<Map<String, dynamic>> fetchedData = [];
      for (var doc in snapshot.docs) {
        final data = doc.data();
        // Support both "keyword" and "keywords" fields from firestore
        final rawKeywords = data['keyword'] ?? data['keywords'] ?? [];
        final answer = data['answer'] ?? '';
        
        List<String> keywords = [];
        if (rawKeywords is List) {
          keywords = rawKeywords.map((e) => e.toString().toLowerCase()).toList();
        }
        
        if (answer.toString().isNotEmpty && keywords.isNotEmpty) {
          fetchedData.add({
            "keywords": keywords,
            "answer": answer.toString()
          });
        }
      }
      if (mounted) {
        setState(() {
          _knowledgeBase = fetchedData;
        });
      }
    } catch (e) {
      debugPrint("Error fetching knowledge base: $e");
    }
  }

  String _getBotResponse(String message) {
    message = message.toLowerCase();
    for (var item in _knowledgeBase) {
      for (var keyword in item["keywords"]) {
        if (message.contains(keyword)) {
          return item["answer"];
        }
      }
    }
    return "क्षमा करें, मुझे समझ नहीं आया। कृपया फिर से प्रयास करें।";
  }

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add({'sender': 'user', 'text': text});
      _isLoading = true;
    });
    _controller.clear();

    String reply = _getBotResponse(text);

    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        setState(() {
          _messages.add({'sender': 'bot', 'text': reply});
          _isLoading = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BPS Banking Assistant'),
        backgroundColor: Colors.blue[800],
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                final isUser = msg['sender'] == 'user';
                return Align(
                  alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12.0),
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                    decoration: BoxDecoration(
                      color: isUser ? Colors.blue[100] : Colors.grey[200],
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Text(
                      msg['text']!,
                      style: const TextStyle(fontSize: 16.0),
                    ),
                  ),
                );
              },
            ),
          ),
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: CircularProgressIndicator(),
            ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'अपना प्रश्न यहाँ पूछें...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24.0),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: 8.0),
                CircleAvatar(
                  backgroundColor: Colors.blue[800],
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white),
                    onPressed: _sendMessage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
