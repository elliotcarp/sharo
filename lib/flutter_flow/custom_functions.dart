import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/auth/firebase_auth/auth_util.dart';

DateTime? startoftoday() {
  final now = DateTime.now();
  return DateTime(
    now.year,
    now.month,
    now.day,
  );
}

DateTime? startoftomorrow() {
  final now = DateTime.now();
  return DateTime(
    now.year,
    now.month,
    now.day + 1,
  );
}

int? msToMinutes(int milliseconds) {
  return (milliseconds / 60000).ceil();
}

String? getWeekKey(DateTime date) {
  final year = date.year;
  final firstDayOfYear = DateTime(year, 1, 1);
  final daysOffset = firstDayOfYear.weekday - 1;
  final firstMonday = firstDayOfYear.subtract(Duration(days: daysOffset));
  final diffDays = date.difference(firstMonday).inDays;
  final weekNumber = (diffDays / 7).floor() + 1;

  return '$year-W${weekNumber.toString().padLeft(2, '0')}';
}

String? rankOrMedal(int? index) {
  final i = index ?? 0;

  if (i == 0) {
    return "🥇";
  } else if (i == 1) {
    return "🥈";
  } else if (i == 2) {
    return "🥉";
  } else {
    return (i + 1).toString();
  }
}

List<double> weeklyMinutesFromDailyStats(List<DailystatsRecord>? stats) {
  // Always return 7 values (Mon -> Sun)
  final values = List<double>.filled(7, 0.0);

  if (stats == null) return values;

  for (final s in stats) {
    final DateTime? d = s.date;
    if (d == null) continue;

    // Dart weekday: Mon=1 ... Sun=7 -> index 0..6
    final int idx = d.weekday - 1;
    if (idx < 0 || idx > 6) continue;

    final double minutes = (s.minuteworked ?? 0).toDouble();

    // If you guarantee 1 doc/day, overwrite:
    values[idx] = minutes;

    // If duplicates could exist for a day, use += instead:
    // values[idx] += minutes;
  }

  return values;
}

List<int> weekXNumbers() {
  return const [1, 2, 3, 4, 5, 6, 7];
}

String getMonthKey(DateTime date) {
  final year = date.year.toString();
  final month = date.month.toString().padLeft(2, '0');
  return '$year-$month';
}

String wrapTextEveryNChars(
  String text,
  int maxChars,
) {
  if (text.trim().isEmpty || maxChars <= 0) return text;

  final words = text.trim().split(RegExp(r'\s+'));
  final lines = <String>[];
  var current = '';

  void pushCurrent() {
    if (current.isNotEmpty) {
      lines.add(current);
      current = '';
    }
  }

  // Splits a long word into chunks that fit maxChars.
  // Adds a '-' at the end of each chunk except the last (optional).
  List<String> splitLongWord(String word) {
    final chunks = <String>[];
    var i = 0;

    while (i < word.length) {
      final remaining = word.length - i;

      // If we have to continue splitting after this chunk, reserve 1 char for '-'
      final needsMoreAfter = remaining > maxChars;
      final chunkLen = needsMoreAfter ? (maxChars - 1) : maxChars;

      final end = (i + chunkLen <= word.length) ? i + chunkLen : word.length;
      var part = word.substring(i, end);

      if (end < word.length) {
        part = '$part-';
      }

      chunks.add(part);
      i = end;
    }

    return chunks;
  }

  for (final word in words) {
    // If word is longer than maxChars, split it and treat each chunk like a "word"
    final pieces = word.length > maxChars ? splitLongWord(word) : [word];

    for (final piece in pieces) {
      if (current.isEmpty) {
        current = piece;
      } else {
        // try to add with a space
        final candidate = '$current $piece';
        if (candidate.length <= maxChars) {
          current = candidate;
        } else {
          // doesn't fit -> new line
          pushCurrent();
          current = piece;
        }
      }

      // Safety: if somehow current exceeded maxChars (shouldn't), force split
      while (current.length > maxChars) {
        lines.add(current.substring(0, maxChars));
        current = current.substring(maxChars);
      }
    }
  }

  pushCurrent();
  return lines.join('\n');
}

DateTime startOfYear(DateTime date) {
  final d = date ?? DateTime.now();
  return DateTime(d.year, 1, 1);
}

DateTime startOfNextYear(DateTime date) {
  return DateTime(date.year + 1, 1, 1);
}

List<double> yearMinutesSeriesFromDailyStats(
  List<DailystatsRecord>? dailyStatsDocs,
  DateTime startOfYear,
  DateTime startOfNextYear,
) {
  final daysInYear = startOfNextYear.difference(startOfYear).inDays;
  final y = List<double>.filled(daysInYear, 0.0);

  if (dailyStatsDocs == null) return y;

  for (final doc in dailyStatsDocs) {
    try {
      final DateTime? date = doc.date as DateTime?;
      final num? minutes = doc.minuteworked as num?;
      if (date == null || minutes == null) continue;

      final idx = date.difference(startOfYear).inDays;
      if (idx >= 0 && idx < daysInYear) {
        y[idx] = minutes.toDouble(); // Fill in the minutes for the specific day
      }
    } catch (_) {
      continue;
    }
  }

  return y;
}

List<int> yearDayIndexXSeries(
  DateTime startOfYear,
  DateTime startOfNextYear,
) {
  final daysInYear = startOfNextYear.difference(startOfYear).inDays;
  return List<int>.generate(daysInYear, (i) => i);
}
