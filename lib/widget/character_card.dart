import 'package:breking_bad/constant/String.dart';
import 'package:breking_bad/data/model/character.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter/material.dart';

class CharacterCard extends StatelessWidget {
  final Character character;
  const CharacterCard({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.8),
            spreadRadius: 2,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: () => Navigator.pushNamed(
            context,
            characterDetailsScreen,
            arguments: character,
            
          ),
          child: GridTile(
            footer: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              color: Colors.black.withValues(alpha: 0.5),
              child: Text(
                character.name,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
                textAlign: TextAlign.center,
              ),
            ),
            child: Hero(
              tag: character.id,
              child: Stack(
                children: [
                  Center(
                    child: Lottie.asset(
                      "assets/animations/Loading.json", // لوتي
                      width: 150,
                      height: 150,
                      fit: BoxFit.contain,
                    ),
                  ),
                  Positioned.fill(
                    child: Image.network(
                      character.image.isNotEmpty
                          ? character.image
                          : "https://via.placeholder.com/150",
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return const SizedBox.shrink(); // لوتي هيظهر بدل ما يسيب مسافة
                      },
                      errorBuilder: (context, error, stackTrace) => Image.asset(
                        "assets/img/error.png",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
