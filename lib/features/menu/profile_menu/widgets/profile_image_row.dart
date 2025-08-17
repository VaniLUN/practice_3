import 'package:flutter/material.dart';

class ProfileImageRow extends StatelessWidget {
  const ProfileImageRow({
    super.key,
    required this.imagesRow,
    this.invert = false,
  });

  final List<String> imagesRow;
  final bool invert;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: Row(
        children: [
          if (invert) _secondImage(0) else _firstImage(0),
          const SizedBox(width: 20),
          if (invert) _firstImage(1) else _secondImage(1),
        ],
      ),
    );
  }

  Widget _firstImage(int index) {
    return Expanded(
      flex: 2,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.asset(
          imagesRow[index],
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _secondImage(int index) {
    return AspectRatio(
      aspectRatio: 1 / 1,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.asset(
          imagesRow[index],
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
