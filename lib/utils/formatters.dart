String formatDuration(DateTime? dateObject) {
  if (dateObject == null) {
    return "00:00:00";
  }
  final utcDate = dateObject.toUtc();
  final hours = utcDate.hour.toString().padLeft(2, '0');
  final minutes = utcDate.minute.toString().padLeft(2, '0');
  final seconds = utcDate.second.toString().padLeft(2, '0');
  return '$hours:$minutes:$seconds';
}

String formatTotalDuration(dynamic totalMilliseconds) {
  double? ms;
  if (totalMilliseconds is double) {
    ms = totalMilliseconds;
  } else if (totalMilliseconds is String) {
    ms = double.tryParse(totalMilliseconds);
  }

  if (ms == null || ms.isNaN || ms < 0) {
    return "00:00:00";
  }

  final duration = Duration(milliseconds: ms.toInt());
  String twoDigits(int n) => n.toString().padLeft(2, '0');
  final hours = twoDigits(duration.inHours);
  final minutes = twoDigits(duration.inMinutes.remainder(60));
  final seconds = twoDigits(duration.inSeconds.remainder(60));
  return "$hours:$minutes:$seconds";
}

