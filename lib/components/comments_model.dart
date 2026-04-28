import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_toggle_icon.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'comments_widget.dart' show CommentsWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CommentsModel extends FlutterFlowModel<CommentsWidget> {
  ///  Local state fields for this component.

  bool? liked = false;

  DocumentReference? selectedcommentref;

  bool? isananswer;

  DocumentReference? selectedAnswerRef;

  bool? clickedsubcomment = false;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Firestore Query - Query a collection] action in Image widget.
  List<FriendsRecord>? currentuserfriends;
  // Stores action output result for [Firestore Query - Query a collection] action in Text widget.
  List<FriendsRecord>? nonuse;
  // Stores action output result for [Backend Call - Read Document] action in Text widget.
  CommentsRecord? action1;
  // Stores action output result for [Backend Call - Read Document] action in Text widget.
  UsersRecord? commente;
  // Stores action output result for [Backend Call - Read Document] action in heart widget.
  Sessions2Record? usersession2;
  // Stores action output result for [Firestore Query - Query a collection] action in Image widget.
  List<FriendsRecord>? currentuserfriends2;
  // Stores action output result for [Firestore Query - Query a collection] action in Row widget.
  List<FriendsRecord>? nonuse2;
  // Stores action output result for [Backend Call - Read Document] action in Text widget.
  AnswersRecord? action2;
  // Stores action output result for [Backend Call - Read Document] action in Text widget.
  UsersRecord? answerer;
  // Stores action output result for [Backend Call - Read Document] action in ToggleIcon widget.
  Sessions2Record? usersession3;
  // State field(s) for CommentsField widget.
  FocusNode? commentsFieldFocusNode;
  TextEditingController? commentsFieldTextController;
  String? Function(BuildContext, String?)? commentsFieldTextControllerValidator;
  // Stores action output result for [Backend Call - Read Document] action in IconButton widget.
  Sessions2Record? sessionofuser;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    commentsFieldFocusNode?.dispose();
    commentsFieldTextController?.dispose();
  }
}
