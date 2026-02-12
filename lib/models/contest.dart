class Contest {
  const Contest({
    required this.title,
    required this.level,
    required this.date,
    required this.timeRange,
    required this.price,
    required this.registered,
    required this.isLiveSoon,
  });

  final String title;
  final String level;
  final String date;
  final String timeRange;
  final String price;
  final String registered;
  final bool isLiveSoon;
}
