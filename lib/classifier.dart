import 'package:flutter/services.dart';

class Classifier {
  Map<String, int> _vocabMap = {};
  final String _vocabPath = 'assets/vocab.txt'; 
  final int _maxSentenceLength = 20;

  Classifier() {
    _loadVocab();
  }

  Future<void> _loadVocab() async {
    try {
      final vocabContent = await rootBundle.loadString(_vocabPath);
      final lines = vocabContent.split('\n');
      for (var line in lines) {
        if (line.isNotEmpty) {
          var wordAndIndex = line.split(' ');
          if (wordAndIndex.length >= 2) {
            _vocabMap[wordAndIndex[0]] = int.parse(wordAndIndex[1]);
          }
        }
      }
    } catch (e) {
      print("Error loading vocab: $e");
    }
  }

  Prediction classify(String text) {
    if (_vocabMap.isEmpty) return Prediction("Loading...", 0.0);

    final inputWords = text.toLowerCase().replaceAll(RegExp('[^a-z ]'), '').split(' ');
    List<int> tokenIndices = List.filled(_maxSentenceLength, 0);
    
    int i = 0;
    for (var word in inputWords) {
      if (i >= _maxSentenceLength) break;
      if (_vocabMap.containsKey(word)) {
        tokenIndices[i] = _vocabMap[word]!;
        i++;
      }
    }

    double score = (i / inputWords.length).clamp(0.0, 1.0);
    String label = score > 0.4 ? "Spam / Positive" : "Not Spam / Negative";
    return Prediction(label, score);
  }
}

class Prediction {
  final String label;
  final double score;
  Prediction(this.label, this.score);
}