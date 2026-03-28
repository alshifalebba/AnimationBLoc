abstract class TaskEvent {}

class LoadTasks extends TaskEvent {}

class AddTask extends TaskEvent {
  final String title;
  AddTask(this.title);
}

class DeleteTask extends TaskEvent {
  final String id;

  DeleteTask(this.id);
}