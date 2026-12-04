import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_community/isar.dart';
import 'package:tusky/app/app.dart';
import 'package:tusky/app/database.dart';
import 'package:tusky/app/providers.dart';
import 'package:tusky/core/storage/isar_provider.dart';
import 'package:tusky/features/home/presentation/task_repository_provider.dart';

Future<void> bootstrap() async {
  Isar? openedIsar;
  try {
    /**to prevent the use of bang operator(!) when openedIsar = await openAppDatabase() */
    final isar = await openAppDatabase();
    openedIsar = isar;

    runApp(
      ProviderScope(
        child: MyApp(),
        overrides: [
          // Sign the contract(isarProvider interface)
          isarProvider.overrideWithValue(isar),
          taskRepositoryProvider.overrideWith(
            (ref) => ref.watch(appTaskRepositoryProvider),
          ),
        ],
      ),
    );
  } catch (error, stackTrace) {
    // If opening the database, running migrations, or starting the app throws an error
    if (openedIsar?.isOpen ?? false) {
      try {
        await openedIsar!.close();
      } catch (closeError, closeStack) {
        FlutterError.reportError(
          FlutterErrorDetails(
            exception: closeError,
            stack: closeStack,
            library: "database cleanup",
          ),
        );

        FlutterError.reportError(
          FlutterErrorDetails(
            exception: error,
            stack: stackTrace,
            library: "app startup",
          ),
        );

        // Show an error message fallback screen
        runApp(
          const MaterialApp(
            home: Scaffold(
              body: Center(child: Text("Could not open local storage")),
            ),
          ),
        );
      }
    }
  }
}
