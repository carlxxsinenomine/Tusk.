import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:tusky/features/add_task/data/models/task_collection.dart';

Future<Isar> openAppDatabase() async {
  final directory = await getApplicationDocumentsDirectory();
  await directory.create(recursive: true);
  return Isar.open(
    [TaskCollectionSchema],
    directory: directory.path,
    name: "tasks",
    relaxedDurability: false,
    inspector: false,
  );
}
