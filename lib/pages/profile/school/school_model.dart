import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'school_widget.dart' show SchoolWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SchoolModel extends FlutterFlowModel<SchoolWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for SchoolInput widget.
  FocusNode? schoolInputFocusNode;
  TextEditingController? schoolInputTextController;
  String? Function(BuildContext, String?)? schoolInputTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    schoolInputFocusNode?.dispose();
    schoolInputTextController?.dispose();
  }
}
