import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

/// Product image with placeholder and error handling.
class ProductImage extends StatelessWidget {
  const ProductImage({
    super.key,
    this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  final String? imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final clip = borderRadius ?? BorderRadius.circular(8);
    if (imageUrl == null || imageUrl!.isEmpty) {
      return _placeholder(context, clip);
    }
    return ClipRRect(
      borderRadius: clip,
      child: CachedNetworkImage(
        imageUrl: imageUrl!,
        width: width,
        height: height,
        fit: fit,
        placeholder: (_, __) => _placeholder(context, clip),
        errorWidget: (_, __, ___) => _errorWidget(context, clip),
      ),
    );
  }

  Widget _placeholder(BuildContext context, BorderRadius clip) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: clip,
      ),
      child: Icon(
        Icons.image_outlined,
        size: 40,
        color: AppColors.textMuted,
      ),
    );
  }

  Widget _errorWidget(BuildContext context, BorderRadius clip) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.accentCoralLight,
        borderRadius: clip,
      ),
      child: Icon(
        Icons.broken_image_outlined,
        size: 40,
        color: AppColors.accentCoral,
      ),
    );
  }
}
