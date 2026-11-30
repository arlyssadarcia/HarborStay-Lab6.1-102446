import 'package:flutter/material.dart';

/// Fixed-aspect photo so every asset fills the same frame (crop with cover).
///
/// Source sizes:
/// - rooms / lobby: 1408 × 768
/// - hotel banner: 1376 × 768
class HarborPhoto extends StatelessWidget {
  const HarborPhoto({
    super.key,
    required this.asset,
    this.kind = HarborPhotoKind.room,
    this.borderRadius = 0,
  });

  static const double thumbSize = 64;

  /// 1408 / 768
  static const double roomAspect = 1408 / 768;

  /// 1376 / 768
  static const double bannerAspect = 1376 / 768;

  final String asset;
  final HarborPhotoKind kind;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final aspect = kind == HarborPhotoKind.banner ? bannerAspect : roomAspect;

    final image = Image.asset(
      asset,
      fit: BoxFit.cover,
      alignment: Alignment.center,
      width: double.infinity,
      height: double.infinity,
      filterQuality: FilterQuality.medium,
    );

    return AspectRatio(
      aspectRatio: aspect,
      child: borderRadius > 0
          ? ClipRRect(
              borderRadius: BorderRadius.circular(borderRadius),
              child: image,
            )
          : image,
    );
  }
}

enum HarborPhotoKind { room, banner }

class HarborThumb extends StatelessWidget {
  const HarborThumb({super.key, required this.asset});

  final String asset;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: HarborPhoto.thumbSize,
      height: HarborPhoto.thumbSize,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(
          asset,
          width: HarborPhoto.thumbSize,
          height: HarborPhoto.thumbSize,
          fit: BoxFit.cover,
          alignment: Alignment.center,
          filterQuality: FilterQuality.medium,
        ),
      ),
    );
  }
}
