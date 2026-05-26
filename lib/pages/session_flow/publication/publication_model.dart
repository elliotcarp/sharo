import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart'
    show TutorialCoachMark;
import 'publication_widget.dart' show PublicationWidget;
import 'package:flutter/material.dart';

class PublicationModel extends FlutterFlowModel<PublicationWidget> {
  ///  Local state fields for this page.

  String? choosensubject = '';

  bool? subjecterror;

  ///  State fields for stateful widgets in this page.

  TutorialCoachMark? selectASubjectController;
  // State field(s) for description2 widget.
  FocusNode? description2FocusNode;
  TextEditingController? description2TextController;
  String? Function(BuildContext, String?)? description2TextControllerValidator;
  // State field(s) for addsubject widget.
  FocusNode? addsubjectFocusNode;
  TextEditingController? addsubjectTextController;
  String? Function(BuildContext, String?)? addsubjectTextControllerValidator;
  // Stores action output result for [Backend Call - Read Document] action in ToEditProfile widget.
  UsersRecord? currentUser;
  // Stores action output result for [Backend Call - Create Document] action in ToEditProfile widget.
  Sessions2Record? currentsession;
  // Stores action output result for [Firestore Query - Query a collection] action in ToEditProfile widget.
  DailystatsRecord? userdailystats;
  // Stores action output result for [Backend Call - Read Document] action in ToEditProfile widget.
  LeaderboardRecord? selfLeaderboard;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    selectASubjectController?.finish();
    description2FocusNode?.dispose();
    description2TextController?.dispose();

    addsubjectFocusNode?.dispose();
    addsubjectTextController?.dispose();
  }
}
