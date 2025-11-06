import 'package:flutter/material.dart';

class ImageListItem extends StatelessWidget {
  final String imageUrl;
  final int imageSize;
  final String user;
  final bool isSelected;

  const ImageListItem({
    super.key,
    required this.imageUrl,
    required this.user,
    required this.imageSize,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  width: double.infinity,
                  child: Image.network(imageUrl, fit: BoxFit.cover),
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(user),
            Text(_formatSize(imageSize)),
          ],
        ),
        if (isSelected)
          Center(
            child: const Icon(Icons.favorite, color: Colors.red, size: 60),
          ),
      ],
    );
  }

  String _formatSize(int size) {
    if (size < 1000) return '$size';
    if (size < 1000000) return '${(size / 1000).toStringAsFixed(1)}K';
    if (size < 1000000000) return '${(size / 1000000).toStringAsFixed(1)}M';
    return '${(size / 1000000000).toStringAsFixed(1)}GB';
  }
}
