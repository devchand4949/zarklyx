import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:jarkly/core/common_widgets/circuler_progress_indigator.dart';
import 'package:jarkly/core/constants/app_color.dart';

enum ImageSourceType { network, asset, file ,svg }

class AppImage extends StatelessWidget {
  final String path;
  final ImageSourceType sourceType;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Color? color;

  const AppImage({
    super.key,
    required this.path,
    required this.sourceType,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    Widget image;

    switch (sourceType) {
      case ImageSourceType.network:
        image = Image.network(
          path,
          width: width,
          height: height,
          fit: fit,
          color: color,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return const Center(
              child: AppCircularProgressIndigator(),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return  Center(
              child: Icon(Icons.error, color: AppColors.myRed, size: 30),
            );
          },
        );
        break;

      case ImageSourceType.asset:
        image = Image.asset(
          path,
          width: width,
          height: height,
          fit: fit,
          color: color,
          errorBuilder: (context, error, stackTrace) {
            return  Center(
              child: Icon(Icons.error, color: AppColors.myRed, size: 30),
            );
          },
        );
        break;

      case ImageSourceType.file:
        image = Image.file(
          File(path),
          width: width,
          height: height,
          fit: fit,
          color: color,
          errorBuilder: (context, error, stackTrace) {
            return  Center(
              child: Icon(Icons.error, color: AppColors.myRed, size: 40),
            );
          },
        );
        break;

      case ImageSourceType.svg:
        image = SvgPicture.asset(
          path,
          width: width,
          height: height,
          colorFilter: color != null ? ColorFilter.mode(color!, BlendMode.srcIn) : null,
        );
    }

    if (borderRadius != null) {
      return ClipRRect(
        borderRadius: borderRadius!,
        child: image,
      );
    }

    return image;
  }
}

class AppDocumentPreview extends StatelessWidget {
  final String path;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Color? color;

  const AppDocumentPreview({
    super.key,
    required this.path, this.width, this.height, required this.fit, this.color,
  });

  bool _isImage(String path) {
    final lower = path.toLowerCase();
    return lower.endsWith('.png') ||
        lower.endsWith('.jpg') ||
        lower.endsWith('.jpeg') ||
        lower.endsWith('.webp');
  }

  IconData _getFileIcon(String path) {
    final lower = path.toLowerCase();

    if (lower.endsWith('.pdf')) return Icons.picture_as_pdf;
    if (lower.endsWith('.doc') || lower.endsWith('.docx'))
      return Icons.description;
    if (lower.endsWith('.xls') || lower.endsWith('.xlsx'))
      return Icons.table_chart;
    if (lower.endsWith('.ppt') || lower.endsWith('.pptx'))
      return Icons.slideshow;

    return Icons.insert_drive_file;
  }

  @override
  Widget build(BuildContext context) {
    if (_isImage(path)) {
      return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: color ?? Colors.grey.shade100,
          ),
        child: path.startsWith('https://')
            ? AppImage(path: path, sourceType: ImageSourceType.network,height: height,width: width,fit: fit,color: color,)
            : AppImage(path: path, sourceType: ImageSourceType.file,height: height,width: width,fit: fit,color: color,)
      );
    }

    // For Other Documents → File Style UI
    return Container(
      height: height,
      width: width,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: color ?? Colors.grey.shade100,
      ),
      child: Row(
        children: [
          Icon(
            _getFileIcon(path),
            size: 40,
            color: Colors.blue,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              path.split('/').last,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}