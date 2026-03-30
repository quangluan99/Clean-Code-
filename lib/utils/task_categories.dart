import 'package:flutter/material.dart';

enum TaskCategory {
  education(Icons.school, Colors.blueGrey),
  health(Icons.favorite, Colors.orange),
  home(Icons.home, Colors.green),
  others(Icons.calendar_month, Colors.purple),
  personal(Icons.person, Color.fromARGB(255, 44, 118, 153)),
  shopping(Icons.shopping_bag, Colors.pink),
  social(Icons.people, Colors.brown),
  travel(Icons.flight, Colors.deepOrange),
  work(Icons.work, Colors.orange);

  static TaskCategory stringToTaskCategory(String value) {
    try {
      return TaskCategory.values.firstWhere((element) => element.name == value);
    } catch (err) {
      return TaskCategory.others;
    }
  }

  final IconData icon;
  final Color color;

  const TaskCategory(this.icon, this.color);
}
