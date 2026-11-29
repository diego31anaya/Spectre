import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:spectre/services/sound_effects.dart';

void playButtonSound(BuildContext context) {
  unawaited(context.read<SoundEffects>().playButtonPress());
}

VoidCallback? withButtonSound(BuildContext context, VoidCallback? onPressed) {
  if (onPressed == null) return null;

  return () {
    playButtonSound(context);
    onPressed();
  };
}
