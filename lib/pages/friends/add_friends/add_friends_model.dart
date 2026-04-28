import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_autocomplete_options_list.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'add_friends_widget.dart' show AddFriendsWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:text_search/text_search.dart';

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
