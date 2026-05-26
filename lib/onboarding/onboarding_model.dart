import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'onboarding_widget.dart' show OnboardingWidget;
import 'package:flutter/material.dart';

class OnboardingModel extends FlutterFlowModel<OnboardingWidget> {
  ///  Local state fields for this page.

  String photo = 'https://pin.it/1GLQ9eydt';

  String? normalizedUsername;

  ///  State fields for stateful widgets in this page.

  bool isDataUploading_onboardpfp3 = false;
  FFUploadedFile uploadedLocalFile_onboardpfp3 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_onboardpfp3 = '';

  // State field(s) for DisplayName widget.
  FocusNode? displayNameFocusNode;
  TextEditingController? displayNameTextController;
  String? Function(BuildContext, String?)? displayNameTextControllerValidator;
  // State field(s) for Username widget.
  FocusNode? usernameFocusNode;
  TextEditingController? usernameTextController;
  String? Function(BuildContext, String?)? usernameTextControllerValidator;
  // State field(s) for SchoolOnboarding widget.
  FocusNode? schoolOnboardingFocusNode;
  TextEditingController? schoolOnboardingTextController;
  String? Function(BuildContext, String?)?
      schoolOnboardingTextControllerValidator;
  // State field(s) for BioOnboarding widget.
  FocusNode? bioOnboardingFocusNode;
  TextEditingController? bioOnboardingTextController;
  String? Function(BuildContext, String?)? bioOnboardingTextControllerValidator;
  // Stores action output result for [Firestore Query - Query a collection] action in SaveOnboarding widget.
  List<UsersRecord>? usernameexists;
  // Stores action output result for [Backend Call - Read Document] action in SaveOnboarding widget.
  UsersRecord? currentuser;
  // Stores action output result for [Backend Call - Create Document] action in SaveOnboarding widget.
  LeaderboardRecord? userselfleaderboard;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    displayNameFocusNode?.dispose();
    displayNameTextController?.dispose();

    usernameFocusNode?.dispose();
    usernameTextController?.dispose();

    schoolOnboardingFocusNode?.dispose();
    schoolOnboardingTextController?.dispose();

    bioOnboardingFocusNode?.dispose();
    bioOnboardingTextController?.dispose();
  }
}
