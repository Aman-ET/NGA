import 'package:flutter/material.dart';
import 'package:nga/core/theme/app_colors.dart';
import 'package:nga/core/theme/app_spacing.dart';

/// Unified image widget supporting both API/network URLs and local assets.
///
/// Priority:
/// 1. Non-empty [imageUrl] -> [Image.network] with loading & error fallback.
/// 2. Non-empty [assetPath] -> [Image.asset] with error fallback.
/// 3. Neither provided -> [fallbackIcon].
///
/// When adopting `cached_network_image`, update only this file and every
/// screen in the app benefits automatically.
class AppImage extends StatelessWidget {
  final String? imageUrl;
  final String? assetPath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final IconData fallbackIcon;
  final double fallbackIconSize;
  final Color? fallbackColor;
  final Color? backgroundColor;

  const AppImage({
    super.key,
    this.imageUrl,
    this.assetPath,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.borderRadius,
    this.fallbackIcon = Icons.eco_outlined,
    this.fallbackIconSize = AppSizes.fallbackIconSize,
    this.fallbackColor,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final trimmedUrl = imageUrl?.trim();
    final trimmedAsset = assetPath?.trim();

    final Widget content;
    if (trimmedUrl != null && trimmedUrl.isNotEmpty) {
      content = Image.network(
        trimmedUrl,
        width: width,
        height: height,
        fit: fit,
        loadingBuilder: (context, image, loadingProgress) {
          if (loadingProgress == null) return image;
          return _PlaceholderBox(
            width: width,
            height: height,
            backgroundColor: backgroundColor ?? AppColors.imagePlaceholder,
            child: const SizedBox(
              width: AppSizes.loadingIndicatorSize,
              height: AppSizes.loadingIndicatorSize,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.primary,
              ),
            ),
          );
        },
        errorBuilder: (_, _, _) => _buildFallback(),
      );
    } else if (trimmedAsset != null && trimmedAsset.isNotEmpty) {
      content = Image.asset(
        trimmedAsset,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (_, _, _) => _buildFallback(),
      );
    } else {
      content = _buildFallback();
    }

    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: content);
    }
    return content;
  }

  Widget _buildFallback() {
    return _PlaceholderBox(
      width: width,
      height: height,
      backgroundColor: backgroundColor ?? AppColors.transparent,
      child: Icon(
        fallbackIcon,
        size: fallbackIconSize,
        color: fallbackColor ?? AppColors.hintText,
      ),
    );
  }
}

class _PlaceholderBox extends StatelessWidget {
  final double? width;
  final double? height;
  final Color backgroundColor;
  final Widget child;

  const _PlaceholderBox({
    this.width,
    this.height,
    required this.backgroundColor,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: backgroundColor,
      alignment: Alignment.center,
      child: child,
    );
  }
}
