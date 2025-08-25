import 'package:english_words/english_words.dart';
import 'package:flutter/material.dart';
import 'package:namer_app/main.dart';
import 'package:provider/provider.dart';

class GeneratorPage extends StatelessWidget {
  const GeneratorPage({super.key});


  @override
  Widget build(BuildContext context) {

    var appState = context.watch<MyAppState>();
    var pair = appState.current;

    return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              BigTextWidget(pair: pair),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 16,
                children: [
                  ElevatedButton.icon(
                    onPressed: appState.toggleFavorite,
                    icon: Icon(
                      appState.favorites.contains(pair)
                          ? Icons.favorite
                          : Icons.favorite_border,
                    ),
                    label: const Text('Like', style: TextStyle(fontSize: 24),),
                  ),
                  ElevatedButton(
                    onPressed: appState.getNext,
                    child: const Text(
                      'Next',
                      style: TextStyle(fontSize: 24),
                    ),
                  ),
                ],
              ),
            ],
          );
  }

}

class BigTextWidget extends StatelessWidget {
  const BigTextWidget({
    super.key,
    required this.pair,
  });

  final WordPair pair;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.only(
          left: 24,
          right: 24,
          top: 8,
          bottom: 8,
          ),
        child: Text(
          pair.asPascalCase,
          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}