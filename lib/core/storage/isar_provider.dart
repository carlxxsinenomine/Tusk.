import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_community/isar.dart';

final isarProvider = Provider<Isar>((ref) {
  throw StateError('Provide the open Isar  isntance at the app boundary');
});
