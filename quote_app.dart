import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const QuoteGeneratorApp());
}

class QuoteGeneratorApp extends StatelessWidget {
  const QuoteGeneratorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quote Generator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
      ),
      home: const QuoteScreen(),
    );
  }
}

class QuoteScreen extends StatefulWidget {
  const QuoteScreen({super.key});

  @override
  State<QuoteScreen> createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen> {
  List<Map<String, String>> quotes = [
    {'text': 'The only way to do great work is to love what you do.', 'author': 'Steve Jobs'},
    {'text': 'In the middle of difficulty lies opportunity.', 'author': 'Albert Einstein'},
    {'text': 'Life is what happens when you\'re busy making other plans.', 'author': 'John Lennon'},
    {'text': 'Get busy living or get busy dying.', 'author': 'Stephen King'},
    {'text': 'You miss 100% of the shots you don\'t take.', 'author': 'Wayne Gretzky'},
    {'text': 'Whether you think you can or you think you can\'t, you\'re right.', 'author': 'Henry Ford'},
    {'text': 'The future belongs to those who believe in the beauty of their dreams.', 'author': 'Eleanor Roosevelt'},
    {'text': 'Success is not final, failure is not fatal: it is the courage to continue that counts.', 'author': 'Winston Churchill'},
    {'text': 'It does not matter how slowly you go as long as you do not stop.', 'author': 'Confucius'},
    {'text': 'The best time to plant a tree was 20 years ago. The second best time is now.', 'author': 'Chinese Proverb'},
  ];

  int currentIndex = 0;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _getRandomQuote();
  }

  void _getRandomQuote() {
    setState(() {
      currentIndex = _random.nextInt(quotes.length);
    });
  }

  void _addQuote() {
    TextEditingController textController = TextEditingController();
    TextEditingController authorController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1A1A2E),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
              color: Colors.white.withOpacity(0.1),
              width: 1,
            ),
          ),
          title: const Text(
            'Add Quote',
            style: TextStyle(color: Color(0xFFE0D5C1)),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: textController,
                style: const TextStyle(color: Color(0xFFF5F0EB)),
                decoration: const InputDecoration(
                  labelText: 'Quote Text',
                  labelStyle: TextStyle(color: Color(0xFFE0D5C1)),
                  border: OutlineInputBorder(),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xFFE0D5C1)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xFFE0D5C1)),
                  ),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: authorController,
                style: const TextStyle(color: Color(0xFFF5F0EB)),
                decoration: const InputDecoration(
                  labelText: 'Author',
                  labelStyle: TextStyle(color: Color(0xFFE0D5C1)),
                  border: OutlineInputBorder(),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xFFE0D5C1)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xFFE0D5C1)),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Cancel',
                style: TextStyle(color: Color(0xFFE0D5C1)),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE0D5C1),
                foregroundColor: const Color(0xFF0A0A0A),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                if (textController.text.isNotEmpty &&
                    authorController.text.isNotEmpty) {
                  setState(() {
                    quotes.add({
                      'text': textController.text,
                      'author': authorController.text,
                    });
                    currentIndex = quotes.length - 1;
                  });
                  Navigator.pop(context);
                }
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  void _removeQuote() {
    if (quotes.length <= 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Cannot remove the last quote'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1A1A2E),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
              color: Colors.white.withOpacity(0.1),
              width: 1,
            ),
          ),
          title: const Text(
            'Remove Quote?',
            style: TextStyle(color: Color(0xFFF5F0EB)),
          ),
          content: Text(
            '"${quotes[currentIndex]['text']}"',
            style: const TextStyle(color: Color(0xFFE0D5C1)),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Cancel',
                style: TextStyle(color: Color(0xFFE0D5C1)),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade800,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                setState(() {
                  quotes.removeAt(currentIndex);
                  if (currentIndex >= quotes.length) {
                    currentIndex = quotes.length - 1;
                  }
                });
                Navigator.pop(context);
              },
              child: const Text('Remove'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 1.5,
            colors: [
              Color(0xFF0A0A2A),
              Color(0xFF0D0D1A),
              Color(0xFF05050F),
            ],
            stops: [0.0, 0.6, 1.0],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Card(
                elevation: 30,
                shadowColor: Colors.black.withOpacity(0.8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(32),
                  side: BorderSide(
                    color: Colors.white.withOpacity(0.06),
                    width: 1,
                  ),
                ),
                color: Colors.black.withOpacity(0.5),
                child: Container(
                  padding: const EdgeInsets.all(32.0),
                  constraints: const BoxConstraints(maxWidth: 500),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.format_quote,
                        size: 70,
                        color: Color(0xFFE0D5C1),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        quotes[currentIndex]['text']!,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w300,
                          height: 1.6,
                          color: Color(0xFFF5F0EB),
                          letterSpacing: 0.3,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      Container(
                        width: 60,
                        height: 1.5,
                        color: const Color(0xFFE0D5C1).withOpacity(0.3),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        '— ${quotes[currentIndex]['author']}',
                        style: const TextStyle(
                          fontSize: 18,
                          color: Color(0xFFE0D5C1),
                          fontWeight: FontWeight.w300,
                          letterSpacing: 0.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 32),
                      ElevatedButton(
                        onPressed: _getRandomQuote,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE0D5C1),
                          foregroundColor: const Color(0xFF0A0A0A),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 48,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                          elevation: 8,
                          shadowColor: Colors.black.withOpacity(0.4),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(Icons.refresh, size: 22),
                            SizedBox(width: 12),
                            Text(
                              'New Quote',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '${quotes.length} quotes • ✦',
                        style: TextStyle(
                          color: const Color(0xFFE0D5C1).withOpacity(0.3),
                          fontSize: 11,
                          fontWeight: FontWeight.w300,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'add',
            onPressed: _addQuote,
            backgroundColor: const Color(0xFFE0D5C1),
            foregroundColor: const Color(0xFF0A0A0A),
            mini: true,
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 8),
          FloatingActionButton(
            heroTag: 'remove',
            onPressed: _removeQuote,
            backgroundColor: Colors.red.shade800,
            foregroundColor: Colors.white,
            mini: true,
            child: const Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}