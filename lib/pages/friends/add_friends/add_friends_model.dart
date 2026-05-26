import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'add_friends_widget.dart' show AddFriendsWidget;
import 'package:flutter/material.dart';

class AddFriendsModel extends FlutterFlowModel<AddFriendsWidget> {
  ///  Local state fields for this page.

  bool? searchActive;

  List<String> requestedIds = [];
  void addToRequestedIds(String item) => requestedIds.add(item);
  void removeFromRequestedIds(String item) => requestedIds.remove(item);
  void removeAtIndexFromRequestedIds(int index) => requestedIds.removeAt(index);
  void insertAtIndexInRequestedIds(int index, String item) =>
      requestedIds.insert(index, item);
  void updateRequestedIdsAtIndex(int index, Function(String) updateFn) =>
      requestedIds[index] = updateFn(requestedIds[index]);

  ///  State fields for stateful widgets in this page.

  // State field(s) for SearchFriends widget.
  final searchFriendsKey = GlobalKey();
  FocusNode? searchFriendsFocusNode;
  TextEditingController? searchFriendsTextController;
  String? searchFriendsSelectedOption;
  String? Function(BuildContext, String?)? searchFriendsTextControllerValidator;
  List<UsersRecord> simpleSearchResults = [];
  // Stores action output result for [Firestore Query - Query a collection] action in AdddFriends widget.
  List<FriendsRequestRecord>? requestPending;
  // Stores action output result for [Firestore Query - Query a collection] action in AdddFriends widget.
  List<FriendsRequestRecord>? requestaccepted;
  // Stores action output result for [Backend Call - Read Document] action in AdddFriends widget.
  UsersRecord? curentUserCollection;
  // Stores action output result for [Firestore Query - Query a collection] action in AdddFriends widget.
  List<FriendsRequestRecord>? requestPending2;
  // Stores action output result for [Firestore Query - Query a collection] action in AdddFriends widget.
  List<FriendsRequestRecord>? requestaccepted2;
  // Stores action output result for [Backend Call - Read Document] action in AdddFriends widget.
  UsersRecord? curentUserCollectioncopy;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    searchFriendsFocusNode?.dispose();
  }
}
