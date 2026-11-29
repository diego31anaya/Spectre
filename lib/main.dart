import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spectre/services/photo_repository.dart';
import 'package:spectre/services/photo_storage.dart';

import 'app.dart';

import 'dart:async';

import 'package:spectre/services/sound_effects.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        Provider<SoundEffects>(
          create: (_) => SoundEffects(),
          dispose: (_, sounds) => unawaited(sounds.dispose()),
        ),
        ChangeNotifierProvider(
          create: (_) => PhotoRepository(storage: PhotoStorage())..loadPhotos(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}
