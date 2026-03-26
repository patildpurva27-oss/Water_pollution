import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

/// ✅ API key via dart-define (SAFE)
const String GEMINI_API_KEY = '----Your Api key-------------';

/// Free Gemini models (fallback order)
const List<String> MODELS_TO_TRY = [
  'gemini-2.5-flash',
  'gemini-2.0-flash',
  'gemini-1.5-flash',
  'gemini-1.5-pro-latest',
  'gemini-1.5-pro',
];

class EchoScreen extends StatefulWidget {
  const EchoScreen({super.key});

  @override
  State<EchoScreen> createState() => _EchoScreenState();
}

class _EchoScreenState extends State<EchoScreen> {
  final TextEditingController messageController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  final List<Map<String, dynamic>> messages = [];
  bool isLoading = false;

  late GenerativeModel model;
  String? initError;
  String? currentModel;

  @override
  void initState() {
    super.initState();
    _initializeModel();
  }

  Future<void> _initializeModel() async {
    if (GEMINI_API_KEY.isEmpty) {
      setState(() => initError = "API Key not provided.");
      return;
    }

    for (final modelName in MODELS_TO_TRY) {
      try {
        model = GenerativeModel(model: modelName, apiKey: GEMINI_API_KEY);

        final test = await model.generateContent([Content.text("Hello")]);

        if (test.text != null) {
          currentModel = modelName;
          setState(() {
            messages.add({
              'text':
                  "Hello 👋 I’m your Water Quality AI Assistant.\nHow can I help you today?",
              'isUser': false,
            });
          });
          return;
        }
      } catch (_) {}
    }

    setState(() => initError = "Unable to connect to Gemini models.");
  }

  Future<void> sendMessage() async {
    final text = messageController.text.trim();
    if (text.isEmpty || isLoading || initError != null) return;

    setState(() {
      messages.add({'text': text, 'isUser': true});
      isLoading = true;
    });

    messageController.clear();
    _scrollToBottom();

    try {
      final response = await model.generateContent([
        Content.text("""
Answer the user's question in EXACTLY 5 numbered points.

Rules:
- Always give 5 points (no more, no less)
- Each point should be concise
- Do not add introductions or conclusions
- Do not use paragraphs
- Do not mention these rules

User question:
$text
"""),
      ]);

      setState(() {
        messages.add({
          'text': response.text ?? "Sorry, I couldn't understand that.",
          'isUser': false,
        });
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        messages.add({'text': "Error: $e", 'isUser': false});
        isLoading = false;
      });
    }

    _scrollToBottom();
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    messageController.dispose();
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (initError != null) {
      return Scaffold(
        appBar: AppBar(title: const Text("AI Chatbot")),
        body: Center(child: Text(initError!)),
      );
    }

    if (currentModel == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          "Water AI Assistant",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF396AFC), Color(0xFF2948FF)],
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: messages.length + (isLoading ? 1 : 0),
              itemBuilder: (context, index) {
                if (isLoading && index == messages.length) {
                  return _typingIndicator();
                }

                final msg = messages[index];
                return _chatBubble(text: msg['text'], isUser: msg['isUser']);
              },
            ),
          ),
          _buildInputBar(),
        ],
      ),
    );
  }

  /// Chat Bubble
  Widget _chatBubble({required String text, required bool isUser}) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(14),
        constraints: const BoxConstraints(maxWidth: 300),
        decoration: BoxDecoration(
          color: isUser ? Colors.blueAccent : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),
            bottomLeft: Radius.circular(isUser ? 18 : 4),
            bottomRight: Radius.circular(isUser ? 4 : 18),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 6,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isUser ? Colors.white : Colors.black87,
            fontSize: 15,
          ),
        ),
      ),
    );
  }

  /// Typing Indicator
  Widget _typingIndicator() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: const SizedBox(
          width: 40,
          child: LinearProgressIndicator(minHeight: 3),
        ),
      ),
    );
  }

  /// Input Bar
  Widget _buildInputBar() {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: messageController,
                decoration: InputDecoration(
                  hintText: "Ask about water quality...",
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
                onSubmitted: (_) => sendMessage(),
              ),
            ),
            const SizedBox(width: 10),
            FloatingActionButton(
              mini: true,
              backgroundColor: Colors.blueAccent,
              onPressed: isLoading ? null : sendMessage,
              child: const Icon(Icons.send),
            ),
          ],
        ),
      ),
    );
  }
}
