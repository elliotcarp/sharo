import '/flutter_flow/flutter_flow_util.dart';
import 'display_name_widget.dart' show DisplayNameWidget;
import 'package:flutter/material.dart';

class DisplayNameModel extends FlutterFlowModel<DisplayNameWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
