import 'package:flutter/material.dart';
import 'classifier.dart'; // Pastikan file classifier.dart sudah ada di folder lib

void main() => runApp(const TFServingDemo());

class TFServingDemo extends StatefulWidget {
  const TFServingDemo({super.key});

  @override
  State<TFServingDemo> createState() => _TFServingDemoState();
}

class _TFServingDemoState extends State<TFServingDemo> {
  final TextEditingController _inputSentenceController = TextEditingController();
  String _resultText = 'Type some text and tap Classify.';
  
  // Inisialisasi Classifier
  late Classifier _classifier;
  bool _isModelLoaded = false;

  @override
  void initState() {
    super.initState();
    _loadModel();
  }

  // Fungsi untuk memuat model TFLite saat aplikasi dibuka
  void _loadModel() async {
    _classifier = Classifier();
    setState(() {
      _isModelLoaded = true;
    });
  }

  // Fungsi untuk melakukan klasifikasi teks secara lokal
  void _onClassifyPressed() {
    if (_inputSentenceController.text.isEmpty) return;

    // Menjalankan proses AI
    final prediction = _classifier.classify(_inputSentenceController.text);
    
    setState(() {
      // Mengambil label (Spam/Not Spam) dan skor keyakinannya
      _resultText = 'Result: ${prediction.label}\nConfidence: ${(prediction.score * 100).toStringAsFixed(2)}%';
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('UAS Text Classification'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: _inputSentenceController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Enter text to analyze',
                  hintText: 'e.g., Win a free prize now!',
                ),
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  FilledButton(
                    onPressed: _isModelLoaded ? _onClassifyPressed : null,
                    child: const Text('Classify'),
                  ),
                  OutlinedButton(
                    onPressed: () {
                      _inputSentenceController.clear();
                      setState(() => _resultText = 'Type some text and tap Classify.');
                    },
                    child: const Text('Reset'),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              const Text('Prediction Result:', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  _resultText,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}