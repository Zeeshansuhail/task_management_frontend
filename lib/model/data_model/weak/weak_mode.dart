class WeakName {
  final String name;
  final DateTime date;
  bool isSelected;

  WeakName({required this.name, required this.date, this.isSelected = false});

  void toggleSelected() {
    isSelected = !isSelected;
  }
}
