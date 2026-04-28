import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'dart:math' as math;
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'timer_widget.dart' show TimerWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TimerModel extends FlutterFlowModel<TimerWidget> {
  ///  Local state fields for this page.

  bool? isrunning = true;

  bool ispaused = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for SeshTimer widget.
  final seshTimerInitialTimeMs = 0;
  int seshTimerMilliseconds = 0;
  String seshTimerValue = StopWatchTimer.getDisplayTime(0, milliSecond: false);
  FlutterFlowTimerController seshTimerController =
      FlutterFlowTimerController(StopWatchTimer(mode: StopWatchMode.countUp));

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    seshTimerController.dispose();
  }
}
