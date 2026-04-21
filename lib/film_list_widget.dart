import 'package:flutter/material.dart';
import 'film_card.dart';
import 'film_list.dart';

class FilmListWidget extends StatelessWidget {
  const FilmListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: filmList.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: FilmCard(film: filmList[index]),
        );
      },
    );
  }
}