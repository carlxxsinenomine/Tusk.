import 'package:equatable/equatable.dart';

sealed class TaskFailure extends Equatable {
  final String message;
  const TaskFailure(this.message);

  @override
  // TODO: implement props
  List<Object?> get props => [message];
}

class LocalStorageFailure extends TaskFailure {
  const LocalStorageFailure(super.message);
}
