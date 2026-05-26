import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'friendsrequests_widget.dart' show FriendsrequestsWidget;
import 'package:flutter/material.dart';

class FriendsrequestsModel extends FlutterFlowModel<FriendsrequestsWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in friendsrequests widget.
  List<FriendsRequestRecord>? pendingfriendrequest;
  // Stores action output result for [Backend Call - Read Document] action in AcceptRequest widget.
  UsersRecord? currentuser;
  // Stores action output result for [Backend Call - Read Document] action in AcceptRequest widget.
  UsersRecord? senderUser;
  // Stores action output result for [Backend Call - Read Document] action in AcceptRequest widget.
  LeaderboardRecord? leaderboardofsender;
  // Stores action output result for [Backend Call - Read Document] action in AcceptRequest widget.
  LeaderboardRecord? leaderboarcurrentuser;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
