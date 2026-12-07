import 'package:flutter/material.dart';
import 'package:nile_pocket/core/theme/app_theme.dart';
import 'package:nile_pocket/features/banknotes/banknote.dart';
import 'package:nile_pocket/features/banknotes/widgets/banknote_viewer.dart';

/// The note's picture, sized to the image's own proportions.
/// Tap it to open the full-screen viewer.
class BanknoteImage extends StatelessWidget {
  const BanknoteImage({super.key, required this.note});

  final Banknote note;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(12);

    return Image.asset(
      note.imagePath,
      // Fill the width; the height follows the image's aspect ratio,
      // so the frame wraps the picture with no empty bands.
      width: double.infinity,
      fit: BoxFit.fitWidth,
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
        return Semantics(
          button: true,
          label: 'View ${note.value} ${note.currency.code} note full screen',
          child: GestureDetector(
            onTap: () => openBanknoteViewer(context, note),
            child: Hero(
              tag: note.imagePath,
              child: ClipRRect(borderRadius: radius, child: child),
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) => ClipRRect(
        borderRadius: radius,
        child: AspectRatio(
          aspectRatio: 2.1,
          child: ColoredBox(
            color: AppColors.sand.withValues(alpha: 0.5),
            child: _Placeholder(note: note),
          ),
        ),
      ),
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({required this.note});

  final Banknote note;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.payments_outlined, color: AppColors.brown, size: 32),
          const SizedBox(height: 4),
          Text(
            '${note.value} ${note.currency.code}',
            style: const TextStyle(
              color: AppColors.darkBrown,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            'Add ${note.fileName}',
            style: const TextStyle(color: AppColors.brown, fontSize: 11),
          ),
        ],
      ),
    );
  }
}
