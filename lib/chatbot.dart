import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class TextGeneratingScreen extends StatefulWidget {
  const TextGeneratingScreen({super.key});

  @override
  State<TextGeneratingScreen> createState() => _TextGeneratingScreenState();
}

class _TextGeneratingScreenState extends State<TextGeneratingScreen> {
  final TextEditingController _controller = TextEditingController();
  String responseText = '';
  bool isLoading = false;

  void generateContent() async {
    final String userInput = _controller.text.trim();
    if (userInput.isEmpty) return;

    setState(() {
      isLoading = true;
      responseText = '';
    });

    const String apiKey = 'AIzaSyBPYRusr9HBT0fb6b_Pq_yVjYnDvIPTLcM'; // Replace with your actual API key
    const String url = 'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent';

    final dio = Dio();
    final data = {
      "contents": [
        {
          "parts": [
            {"text": userInput}
          ]
        }
      ]
    };

    try {
      final response = await dio.post(
        url,
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "X-goog-api-key": apiKey,
          },
        ),
        data: data,
      );

      final candidates = response.data['candidates'];
      final contentText = candidates != null &&
              candidates.length > 0 &&
              candidates[0]['content'] != null &&
              candidates[0]['content']['parts'] != null &&
              candidates[0]['content']['parts'].length > 0
          ? candidates[0]['content']['parts'][0]['text']
          : "No response received.";

      setState(() {
        responseText = contentText;
      });
    } catch (e) {
      setState(() {
        responseText = 'Error: $e';
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }

    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Chat Bot",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Response Container
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(12),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue.shade200),
                ),
                child: isLoading
                    ? Center(child: CircularProgressIndicator())
                    : SingleChildScrollView(
                        child: Text(
                          responseText.isEmpty ? "Ask something..." : responseText,
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 16),

            // Input Row
            Row(
              children: [
                // TextField
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: "Enter your question...",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    ),
                  ),
                ),
                const SizedBox(width: 8),

                // Send Button
                IconButton(
                  icon: Icon(Icons.send_rounded, color: Colors.blue),
                  onPressed: generateContent,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
