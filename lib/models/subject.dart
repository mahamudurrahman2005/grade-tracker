class Subject {
  final String name;
  final int _mark;

  Subject(this.name, this._mark);

  // Getter to access the private _mark field
  int get mark => _mark;

  // Grade getter returning A (>=80), B (>=65), C (>=50), or F
  String get grade {
    if (_mark >= 80) {
      return 'A';
    } else if (_mark >= 65) {
      return 'B';
    } else if (_mark >= 50) {
      return 'C';
    } else {
      return 'F';
    }
  }
}
