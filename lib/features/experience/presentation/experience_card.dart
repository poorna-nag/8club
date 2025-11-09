import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hostspot/features/experience/data/experience.dart';

class ExperienceCard extends StatelessWidget {
  final ExperienceModel model;
  final bool isSelected;
  final VoidCallback onTap;

  const ExperienceCard({
    super.key,
    required this.model,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(12);
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: radius,
            child: SizedBox(
              width: 120,
              height: 140,
              child: ColorFiltered(
                colorFilter: isSelected
                    ? const ColorFilter.mode(
                        Colors.transparent,
                        BlendMode.multiply,
                      )
                    : const ColorFilter.mode(Colors.grey, BlendMode.saturation),
                child: CachedNetworkImage(
                  imageUrl: model.imageUrl,
                  fit: BoxFit.cover,
                  placeholder: (c, u) => Container(color: Colors.black12),
                  errorWidget: (c, u, e) => Container(
                    color: Colors.black12,
                    child: const Center(child: Icon(Icons.error)),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 8,
            bottom: 28,
            child: SizedBox(
              width: 100,
              child: Text(
                model.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  shadows: [Shadow(blurRadius: 4, offset: Offset(0, 1))],
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          if (isSelected)
            const Positioned(
              right: 8,
              top: 8,
              child: CircleAvatar(
                radius: 12,
                backgroundColor: Colors.white,
                child: Icon(Icons.check, size: 16, color: Colors.black),
              ),
            ),
        ],
      ),
    );
  }
}
