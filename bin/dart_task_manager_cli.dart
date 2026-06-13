import 'dart:io';

class Task {
  int id;
  String title;
  bool isDone;

  Task(this.id, this.title, this.isDone);
}

class TaskManager {
  List<Task> tasks;

  TaskManager() : tasks = [];
  void addTask(String title) {
    tasks.add(Task(tasks.length + 1, title, false));
  }

  void listTasks() {
    if (tasks.isEmpty) {
      print('No Task found');
      return;
    }
    for (var i = 0; i < tasks.length; i++) {
      print(
          '${tasks[i].id}. [${tasks[i].isDone ? 'Done' : ' '}] ${tasks[i].title}');
    }
  }

  void deleteTask(int id) {
    for (var task in tasks) {
      if (task.id == id) {
        tasks.remove(task);
        print('Task # $id is deleted');
        return;
      }
    }
    print('Task $id not found');
  }

  void completeTask(int id) {
    for (var task in tasks) {
      if (task.id == id) {
        task.isDone = true;
        print('Task $id Completed');

        return;
      }
    }
    print('Task $id not found');
  }
}

void main() {
  final tm = TaskManager();
    print('----------------------------');
  print("Welcome to my Task Manager");
  while (true) {
    print('----------------------------');
    print("1- Add Tasks");
    print("2- Complete Tasks");
    print("3- Delete Tasks");
    print("4- List Tasks");
    print("5- Exit");
    print('----------------------------');
    stdout.write('Enter yout Choice : ');
    var input = stdin.readLineSync() ?? ' ';

    switch (input) {
      case '1':
        stdout.write("Enter the Task : ");
        var title = stdin.readLineSync();
        tm.addTask(title ?? ' ');
        break;
      case '2':
        stdout.write('Enter id of Task : ');
        int id = int.parse(stdin.readLineSync() ?? '0');
        tm.completeTask(id);
        break;
      case '3':
        stdout.write('Enter id of Task : ');
        int id = int.parse(stdin.readLineSync() ?? '0');
        tm.deleteTask(id);
        break;
      case '4':
        tm.listTasks();
        break;
      case '5':
        print('Thanks for using Task Manager');
        return;
      default:
        print('Invalid choice');
    }
  }
}
