import '/flutter_flow/flutter_flow_util.dart';
import 'bio_widget.dart' show BioWidget;
import 'package:flutter/material.dart';

class BioModel extends FlutterFlowModel<BioWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for BioInput widget.
  FocusNode? bioInputFocusNode;
  TextEditingController? bioInputTextController;
  String? Function(BuildContext, String?)? bioInputTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    bioInputFocusNode?.dispose();
    bioInputTextController?.dispose();
  }
}
