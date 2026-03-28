import 'package:crudanimationbloc/Bloc/bloc/task_manager_event.dart';
import 'package:crudanimationbloc/Bloc/bloc/task_manager_state.dart';
import 'package:crudanimationbloc/screens/model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final List<TaskModel> _tasks = [];

  TaskBloc() : super(TaskInitial()) {
    on<LoadTasks>(_onLoadTasks);
    on<AddTask>(_onAddTask);
    on<DeleteTask>(_onDeleteTask);
  }

  void _onLoadTasks(LoadTasks event, Emitter<TaskState> emit) {
    emit(TaskLoaded(List.from(_tasks)));
  }

  void _onAddTask(AddTask event, Emitter<TaskState> emit) {
    final task = TaskModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: event.title,
    );

    _tasks.add(task);
    emit(TaskLoaded(List.from(_tasks)));
  }

  void _onDeleteTask(DeleteTask event, Emitter<TaskState> emit) {
    _tasks.removeWhere((task) => task.id == event.id);
    emit(TaskLoaded(List.from(_tasks)));
  }
}