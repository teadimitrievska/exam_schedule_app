String formatDate(DateTime d){
  const List<String> months = ['Јануари', 'Февруари', 'Март', 'Април', 'Мај',
    'Јуни', 'Јули', 'Август', 'Септември', 'Октомври', 'Ноември', 'Декември'];
  return '${d.day} ${months[d.month - 1]}, ${d.year}';
}

String formatTime(DateTime t){
  final hour = t.hour.toString().padLeft(2, '0');
  final minute = t.minute.toString().padLeft(2, '0');
  return '$hour:$minute';
}

String formatRemaining(Duration diff) {
  final days = diff.inDays;
  final hours = diff.inHours % 24;
  return '$days дена, $hours часа';
}