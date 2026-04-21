import 'package:flutter/material.dart';
import 'models/film.dart';

class FilmCard extends StatelessWidget {
  const FilmCard({super.key, required this.film});
  final Film film;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.hardEdge,
      child: InkWell(
        onTap: () => _showDetails(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPoster(),
            _buildInfo(),
          ],
        ),
      ),
    );
  }

  void _showDetails(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Режиссёр: ${film.director}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Widget _buildPoster() {
    return Image.asset(
      film.imagePath,
      height: 300,
      width: double.infinity,
      fit: BoxFit.cover,
    );
  }

  Widget _buildInfo() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTitleRow(),
          const SizedBox(height: 4),
          _buildGenre(),
          const SizedBox(height: 4),
          _buildDirector(),
          const SizedBox(height: 8),
          _buildRating(),
          const SizedBox(height: 8),
          _buildDescription(),
        ],
      ),
    );
  }

  Widget _buildTitleRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            film.title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Text(
          '${film.year}',
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildGenre() {
    return Text(
      film.genre,
      style: const TextStyle(
        color: Colors.deepPurple,
        fontSize: 13,
      ),
    );
  }

  Widget _buildDirector() {
    return Text(
      'Режиссёр: ${film.director}',
      style: const TextStyle(
        color: Colors.blueGrey,
        fontSize: 12,
        fontStyle: FontStyle.italic,
      ),
    );
  }

  Widget _buildRating() {
    return Row(
      children: [
        const Icon(Icons.star, color: Colors.amber, size: 18),
        const SizedBox(width: 4),
        Text(
          film.rating.toStringAsFixed(1),
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildDescription() {
    return Text(
      film.description,
      style: const TextStyle(
        fontSize: 13,
        color: Colors.black87,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}