import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'friendsrequests_model.dart';
export 'friendsrequests_model.dart';

class FriendsrequestsWidget extends StatefulWidget {
  const FriendsrequestsWidget({super.key});

  static String routeName = 'friendsrequests';
  static String routePath = '/friendsrequests';

  @override
  State<FriendsrequestsWidget> createState() => _FriendsrequestsWidgetState();
}

class _FriendsrequestsWidgetState extends State<FriendsrequestsWidget> {
  late FriendsrequestsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FriendsrequestsModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.pendingfriendrequest = await queryFriendsRequestRecordOnce(
        parent: currentUserReference,
        queryBuilder: (friendsRequestRecord) => friendsRequestRecord.where(
          'status',
          isEqualTo: 'pending',
        ),
        limit: 1,
      );
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primary,
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 20.0),
                    child: FlutterFlowIconButton(
                      borderRadius: 8.0,
                      buttonSize: 40.0,
                      fillColor: FlutterFlowTheme.of(context).primary,
                      icon: Icon(
                        Icons.chevron_left_sharp,
                        color: FlutterFlowTheme.of(context).info,
                        size: 24.0,
                      ),
                      onPressed: () async {
                        context.safePop();

                        await currentUserReference!
                            .update(createUsersRecordData(
                          hasfriendsrequest: false,
                        ));
                      },
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(0.0, 30.0, 0.0, 40.0),
                    child: Text(
                      'Friends',
                      style:
                          FlutterFlowTheme.of(context).headlineMedium.override(
                                font: GoogleFonts.inter(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .headlineMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineMedium
                                      .fontStyle,
                                ),
                                color: FlutterFlowTheme.of(context).secondary,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .headlineMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .headlineMedium
                                    .fontStyle,
                              ),
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 20.0),
                    child: FlutterFlowIconButton(
                      borderRadius: 8.0,
                      buttonSize: 40.0,
                      fillColor: FlutterFlowTheme.of(context).primary,
                      icon: Icon(
                        Icons.chevron_left_sharp,
                        color: FlutterFlowTheme.of(context).primary,
                        size: 24.0,
                      ),
                      onPressed: () {
                        print('IconButton pressed ...');
                      },
                    ),
                  ),
                ],
              ),
              if (valueOrDefault<bool>(
                      currentUserDocument?.hasfriendsrequest, false) ==
                  false)
                Align(
                  alignment: const AlignmentDirectional(0.0, 0.0),
                  child: Padding(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 15.0),
                    child: AuthUserStreamWidget(
                      builder: (context) => Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Align(
                            alignment: const AlignmentDirectional(0.0, 0.0),
                            child: Icon(
                              Icons.notifications_off,
                              color: FlutterFlowTheme.of(context).secondary,
                              size: 24.0,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                0.0, 5.0, 0.0, 5.0),
                            child: Text(
                              'No new requests',
                              style: FlutterFlowTheme.of(context)
                                  .headlineMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .headlineMedium
                                          .fontStyle,
                                    ),
                                    color:
                                        FlutterFlowTheme.of(context).secondary,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .headlineMedium
                                        .fontStyle,
                                  ),
                            ),
                          ),
                          Text(
                            'We\'ll inform you when we\'ll have\n  news for you',
                            textAlign: TextAlign.center,
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.normal,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context).secondary,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.normal,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              if (valueOrDefault<bool>(
                      currentUserDocument?.hasfriendsrequest, false) ==
                  true)
                Align(
                  alignment: const AlignmentDirectional(-1.0, 0.0),
                  child: Padding(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(18.0, 0.0, 0.0, 5.0),
                    child: AuthUserStreamWidget(
                      builder: (context) => Text(
                        'Friends requests',
                        style:
                            FlutterFlowTheme.of(context).labelMedium.override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  color: const Color(0xFFB8B8B8),
                                  fontSize: 14.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                      ),
                    ),
                  ),
                ),
              if (valueOrDefault<bool>(
                      currentUserDocument?.hasfriendsrequest, false) ==
                  false)
                Align(
                  alignment: const AlignmentDirectional(-1.0, 0.0),
                  child: Padding(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(18.0, 0.0, 0.0, 5.0),
                    child: AuthUserStreamWidget(
                      builder: (context) => Text(
                        'Past friends requests',
                        style:
                            FlutterFlowTheme.of(context).labelMedium.override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  color: const Color(0xFFB8B8B8),
                                  fontSize: 14.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                      ),
                    ),
                  ),
                ),
              Flexible(
                child: StreamBuilder<List<FriendsRequestRecord>>(
                  stream: queryFriendsRequestRecord(
                    parent: currentUserReference,
                    queryBuilder: (friendsRequestRecord) =>
                        friendsRequestRecord.where(
                      'status',
                      isEqualTo: 'pending',
                    ),
                  ),
                  builder: (context, snapshot) {
                    // Customize what your widget looks like when it's loading.
                    if (!snapshot.hasData) {
                      return Center(
                        child: SizedBox(
                          width: 50.0,
                          height: 50.0,
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                              FlutterFlowTheme.of(context).primary,
                            ),
                          ),
                        ),
                      );
                    }
                    List<FriendsRequestRecord>
                        friendsRequestsFriendsRequestRecordList =
                        snapshot.data!;

                    return ListView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      scrollDirection: Axis.vertical,
                      itemCount: friendsRequestsFriendsRequestRecordList.length,
                      itemBuilder: (context, friendsRequestsIndex) {
                        final friendsRequestsFriendsRequestRecord =
                            friendsRequestsFriendsRequestRecordList[
                                friendsRequestsIndex];
                        return Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                              16.0, 4.0, 16.0, 8.0),
                          child: Container(
                            width: double.infinity,
                            constraints: const BoxConstraints(
                              minHeight: 55.0,
                            ),
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              boxShadow: const [
                                BoxShadow(
                                  blurRadius: 4.0,
                                  color: Color(0x32000000),
                                  offset: Offset(
                                    0.0,
                                    2.0,
                                  ),
                                )
                              ],
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            child: Padding(
                              padding: const EdgeInsetsDirectional.fromSTEB(
                                  8.0, 0.0, 8.0, 0.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      context.pushNamed(
                                        UsersprofileWidget.routeName,
                                        queryParameters: {
                                          'usersRef': serializeParam(
                                            friendsRequestsFriendsRequestRecord
                                                .fromUserRef,
                                            ParamType.DocumentReference,
                                          ),
                                        }.withoutNulls,
                                      );
                                    },
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(26.0),
                                      child: Image.network(
                                        friendsRequestsFriendsRequestRecord
                                            .profilPictureOfSender,
                                        width: 36.0,
                                        height: 36.0,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) =>
                                                Image.asset(
                                          'assets/images/error_image.jpeg',
                                          width: 36.0,
                                          height: 36.0,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsetsDirectional.fromSTEB(
                                          12.0, 0.0, 0.0, 0.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding:
                                                const EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 5.0, 0.0, 0.0),
                                            child: InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                context.pushNamed(
                                                  UsersprofileWidget.routeName,
                                                  queryParameters: {
                                                    'usersRef': serializeParam(
                                                      friendsRequestsFriendsRequestRecord
                                                          .fromUserRef,
                                                      ParamType
                                                          .DocumentReference,
                                                    ),
                                                  }.withoutNulls,
                                                );
                                              },
                                              child: Text(
                                                friendsRequestsFriendsRequestRecord
                                                    .displayNameOfSender,
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          fontSize: 15.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                              ),
                                            ),
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 4.0, 0.0, 5.0),
                                                child: Text(
                                                  friendsRequestsFriendsRequestRecord
                                                      .usernameOfSender,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .labelMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  FFButtonWidget(
                                    onPressed: () async {
                                      // status accepted

                                      await friendsRequestsFriendsRequestRecord
                                          .reference
                                          .update(
                                              createFriendsRequestRecordData(
                                        status: 'accepted',
                                      ));
                                      // Current user friend creation

                                      await FriendsRecord.createDoc(
                                        currentUserReference!,
                                        id: friendsRequestsFriendsRequestRecord
                                            .fromUserId,
                                      ).set(createFriendsRecordData(
                                        friendId:
                                            friendsRequestsFriendsRequestRecord
                                                .fromUserId,
                                        createdAt: getCurrentTimestamp,
                                        friendsUserRef:
                                            friendsRequestsFriendsRequestRecord
                                                .fromUserRef,
                                      ));
                                      // read curent user pfp
                                      _model.currentuser =
                                          await UsersRecord.getDocumentOnce(
                                              currentUserReference!);
                                      // other user friends creation

                                      await FriendsRecord.createDoc(
                                        friendsRequestsFriendsRequestRecord
                                            .fromUserRef!,
                                        id: currentUserUid,
                                      ).set(createFriendsRecordData(
                                        friendId: currentUserUid,
                                        createdAt: getCurrentTimestamp,
                                        friendsUserRef: currentUserReference,
                                      ));
                                      // -1 notif +1 friend

                                      await currentUserReference!.update({
                                        ...mapToFirestore(
                                          {
                                            'number_of_notifications':
                                                FieldValue.increment(-(1)),
                                            'number_of_friends':
                                                FieldValue.increment(1),
                                          },
                                        ),
                                      });
                                      // +1 friend

                                      await friendsRequestsFriendsRequestRecord
                                          .fromUserRef!
                                          .update({
                                        ...mapToFirestore(
                                          {
                                            'number_of_friends':
                                                FieldValue.increment(1),
                                          },
                                        ),
                                      });
                                      // get sender user info
                                      _model.senderUser =
                                          await UsersRecord.getDocumentOnce(
                                              friendsRequestsFriendsRequestRecord
                                                  .fromUserRef!);
                                      // get leaderboard of sender
                                      _model.leaderboardofsender =
                                          await LeaderboardRecord
                                              .getDocumentOnce(_model
                                                  .senderUser!
                                                  .selfLeaderboardRef!);
                                      // create current user sender leaderboard

                                      await LeaderboardRecord.createDoc(
                                        currentUserReference!,
                                        id: friendsRequestsFriendsRequestRecord
                                            .fromUserId,
                                      ).set(createLeaderboardRecordData(
                                        friendId: _model
                                            .leaderboardofsender?.friendId,
                                        displayName: _model
                                            .leaderboardofsender?.displayName,
                                        photoUrl: _model
                                            .leaderboardofsender?.photoUrl,
                                        weekMinutes: _model
                                            .leaderboardofsender?.weekMinutes,
                                        totalminutes: _model
                                            .leaderboardofsender?.totalminutes,
                                        updateAt: _model
                                            .leaderboardofsender?.updateAt,
                                        weekKey:
                                            _model.leaderboardofsender?.weekKey,
                                        friendreference: _model
                                            .leaderboardofsender
                                            ?.friendreference,
                                        monthKey: _model
                                            .leaderboardofsender?.monthKey,
                                      ));
                                      // get current user leaderboard
                                      _model.leaderboarcurrentuser =
                                          await LeaderboardRecord
                                              .getDocumentOnce(
                                                  currentUserDocument!
                                                      .selfLeaderboardRef!);
                                      // create sender side, current user leaderboard

                                      await LeaderboardRecord.createDoc(
                                        friendsRequestsFriendsRequestRecord
                                            .fromUserRef!,
                                        id: currentUserUid,
                                      ).set(createLeaderboardRecordData(
                                        friendId: _model
                                            .leaderboarcurrentuser?.friendId,
                                        displayName: _model
                                            .leaderboarcurrentuser?.displayName,
                                        photoUrl: _model
                                            .leaderboarcurrentuser?.photoUrl,
                                        weekMinutes: _model
                                            .leaderboarcurrentuser?.weekMinutes,
                                        totalminutes: _model
                                            .leaderboarcurrentuser
                                            ?.totalminutes,
                                        updateAt: _model
                                            .leaderboarcurrentuser?.updateAt,
                                        weekKey: _model
                                            .leaderboarcurrentuser?.weekKey,
                                        friendreference: _model
                                            .leaderboarcurrentuser
                                            ?.friendreference,
                                      ));

                                      safeSetState(() {});
                                    },
                                    text: 'Add',
                                    options: FFButtonOptions(
                                      width: 70.0,
                                      height: 36.0,
                                      padding: const EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 0.0),
                                      iconPadding:
                                          const EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.outfit(
                                              fontWeight: FontWeight.normal,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: Colors.white,
                                            fontSize: 14.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.normal,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                      elevation: 2.0,
                                      borderSide: const BorderSide(
                                        color: Colors.transparent,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                  ),
                                  FlutterFlowIconButton(
                                    borderRadius: 8.0,
                                    buttonSize: 40.0,
                                    fillColor:
                                        FlutterFlowTheme.of(context).secondary,
                                    icon: Icon(
                                      Icons.close_sharp,
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      size: 24.0,
                                    ),
                                    onPressed: () async {
                                      await friendsRequestsFriendsRequestRecord
                                          .reference
                                          .delete();
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
