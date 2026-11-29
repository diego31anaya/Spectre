import 'package:flutter/material.dart';
import 'package:spectre/components/button_sound.dart';
import 'package:spectre/constants/app_sizes.dart';

class CameraButtons extends StatefulWidget {
  final bool isFlashlightOn;
  final bool isNightVisionOn;
  final VoidCallback? onToggleFlashlight;
  final VoidCallback? onToggleNightVision;
  final VoidCallback? onCaptured;

  const CameraButtons({
    super.key,
    required this.isFlashlightOn,
    required this.isNightVisionOn,
    required this.onToggleFlashlight,
    required this.onToggleNightVision,
    required this.onCaptured,
  });

  @override
  State<CameraButtons> createState() => _CameraButtonsState();
}

class _CameraButtonsState extends State<CameraButtons> {
  Widget _captureButton() {
    final colors = Theme.of(context).colorScheme;
    return IconButton.filled(
      onPressed: withButtonSound(context, widget.onCaptured),
      icon: const Icon(Icons.camera_alt_outlined),
      iconSize: 28,
      style: IconButton.styleFrom(
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
        padding: const EdgeInsets.all(AppSpacing.md),
      ),
    );
  }

  Widget _flashlightButton() {
    final colors = Theme.of(context).colorScheme;
    return IconButton.filled(
      onPressed: withButtonSound(context, widget.onToggleFlashlight),
      icon: Icon(
        widget.isFlashlightOn ? Icons.flashlight_on : Icons.flashlight_off,
      ),
      iconSize: 20,
      style: IconButton.styleFrom(
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
        padding: const EdgeInsets.all(AppSpacing.sm),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  Widget _nightVisionButton() {
    final colors = Theme.of(context).colorScheme;
    return IconButton.filled(
      onPressed: withButtonSound(context, widget.onToggleNightVision),
      icon: Icon(widget.isNightVisionOn ? Icons.nightlight : Icons.sunny),
      iconSize: 20,
      style: IconButton.styleFrom(
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
        padding: const EdgeInsets.all(AppSpacing.sm),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      width: double.infinity,
      child: Column(
        spacing: AppSpacing.xs,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _nightVisionButton(),
              _captureButton(),
              _flashlightButton(),
            ],
          ),
          Text(
            "CAPTURE GHOST",
            style: TextStyle(
              color: colors.primary,
              fontSize: AppFontSizes.subtitle,
            ),
          ),
        ],
      ),
    );
  }
}
