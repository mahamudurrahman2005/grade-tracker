import 'package:flutter/material.dart';
import '../models/subject.dart';

class GradeProvider extends ChangeNotifier {
  // Main list of subjects
  final List<Subject> _subjects = [];

  // Active theme mode (false = Light, true = Dark)
  bool _isDarkMode = false;

  // Active screen index for the BottomNavigationBar
  int _currentIndex = 0;

  // Getters
  List<Subject> get subjects => List.unmodifiable(_subjects);
  bool get isDarkMode => _isDarkMode;
  int get currentIndex => _currentIndex;

  // Setters and Actions
  void addSubject(String name, int mark) {
    _subjects.add(Subject(name, mark));
    notifyListeners();
  }

  void removeSubjectAt(int index) {
    if (index >= 0 && index < _subjects.length) {
      _subjects.removeAt(index);
      notifyListeners();
    }
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void setCurrentIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  // Uses .map() to map subjects to their marks and calculate the average
  double get averageMark {
    if (_subjects.isEmpty) return 0.0;
    final totalMarks = _subjects.map((s) => s.mark).fold<int>(0, (sum, mark) => sum + mark);
    return totalMarks / _subjects.length;
  }

  // Overall grade based on the average mark
  String get overallGrade {
    final avg = averageMark;
    if (avg >= 80) return 'A';
    if (avg >= 65) return 'B';
    if (avg >= 50) return 'C';
    return 'F';
  }

  // Uses .where() to filter passing subjects (marks >= 50, i.e., grade is A, B, or C)
  List<Subject> get passingSubjects {
    return _subjects.where((subject) => subject.grade != 'F').toList();
  }

  // Uses .where() to filter failing subjects
  List<Subject> get failingSubjects {
    return _subjects.where((subject) => subject.grade == 'F').toList();
  }
}
