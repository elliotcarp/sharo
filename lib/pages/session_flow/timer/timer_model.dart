import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'timer_widget.dart' show TimerWidget;
import 'package:flutter/material.dart';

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
