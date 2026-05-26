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
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'comments_model.dart';
export 'comments_model.dart';

class CommentsWidget extends StatefulWidget {
  const CommentsWidget({
    super.key,
    required this.sessions2ref,
  });

  final DocumentReference? sessions2ref;

  @override
  State<CommentsWidget> createState() => _CommentsWidgetState();
}

class _CommentsWidgetState extends State<CommentsWidget> {
  late CommentsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CommentsModel());

    _model.commentsFieldTextController ??= TextEditingController(text: () {
      if ((_model.selectedcommentref != null) &&
          (_model.clickedsubcomment == false)) {
        return 'Answer @${_model.commente?.displayName}';
      } else if (_model.selectedAnswerRef != null) {
        return 'Answer @${_model.answerer?.displayName}';
      } else {
        return '';
      }
    }());
    _model.commentsFieldFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: const AlignmentDirectional(0.0, 1.0),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 2.0, 0.0),
        child: Container(
          width: double.infinity,
          height: 400.0,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).primary,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(24.0),
              topRight: Radius.circular(24.0),
            ),
            border: Border.all(
              color: FlutterFlowTheme.of(context).secondary,
              width: 1.0,
            ),
          ),
          alignment: const AlignmentDirectional(0.0, -1.0),
          child: Align(
            alignment: const AlignmentDirectional(0.0, -1.0),
            child: Stack(
              alignment: const AlignmentDirectional(0.0, 0.0),
              children: [
                Align(
                  alignment: const AlignmentDirectional(0.0, 1.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Align(
                        alignment: const AlignmentDirectional(0.0, -1.0),
                        child: Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                              4.0, 10.0, 4.0, 15.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              FlutterFlowIconButton(
                                borderRadius: 8.0,
                                buttonSize: 40.0,
                                fillColor: FlutterFlowTheme.of(context).primary,
                                icon: Icon(
                                  Icons.close_rounded,
                                  color: FlutterFlowTheme.of(context).info,
                                  size: 24.0,
                                ),
                                onPressed: () async {
                                  Navigator.pop(context);
                                },
                              ),
                              Text(
                                'Comments',
                                style: FlutterFlowTheme.of(context)
                                    .headlineMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .headlineMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .headlineMedium
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .secondary,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .headlineMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .headlineMedium
                                          .fontStyle,
                                    ),
                                overflow: TextOverflow.clip,
                              ),
                              FlutterFlowIconButton(
                                borderRadius: 8.0,
                                buttonSize: 40.0,
                                fillColor: FlutterFlowTheme.of(context).primary,
                                icon: Icon(
                                  Icons.close_rounded,
                                  color: FlutterFlowTheme.of(context).primary,
                                  size: 24.0,
                                ),
                                onPressed: () {
                                  print('IconButton pressed ...');
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                      Flexible(
                        child: Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 70.0),
                          child: StreamBuilder<List<CommentsRecord>>(
                            stream: queryCommentsRecord(
                              queryBuilder: (commentsRecord) => commentsRecord
                                  .where(
                                    'sessionRef',
                                    isEqualTo: widget.sessions2ref,
                                  )
                                  .orderBy('createdAt', descending: true),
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
                              List<CommentsRecord>
                                  listViewCommentsCommentsRecordList =
                                  snapshot.data!;

                              return ListView.builder(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                scrollDirection: Axis.vertical,
                                itemCount:
                                    listViewCommentsCommentsRecordList.length,
                                itemBuilder: (context, listViewCommentsIndex) {
                                  final listViewCommentsCommentsRecord =
                                      listViewCommentsCommentsRecordList[
                                          listViewCommentsIndex];
                                  return Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsetsDirectional.fromSTEB(
                                            10.0, 0.0, 0.0, 10.0),
                                        child: StreamBuilder<UsersRecord>(
                                          stream: UsersRecord.getDocument(
                                              listViewCommentsCommentsRecord
                                                  .commenterRef!),
                                          builder: (context, snapshot) {
                                            // Customize what your widget looks like when it's loading.
                                            if (!snapshot.hasData) {
                                              return Center(
                                                child: SizedBox(
                                                  width: 50.0,
                                                  height: 50.0,
                                                  child:
                                                      CircularProgressIndicator(
                                                    valueColor:
                                                        AlwaysStoppedAnimation<
                                                            Color>(
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }

                                            final rowCommentsUsersRecord =
                                                snapshot.data!;

                                            return Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  10.0,
                                                                  0.0),
                                                      child: InkWell(
                                                        splashColor:
                                                            Colors.transparent,
                                                        focusColor:
                                                            Colors.transparent,
                                                        hoverColor:
                                                            Colors.transparent,
                                                        highlightColor:
                                                            Colors.transparent,
                                                        onTap: () async {
                                                          // query user friends
                                                          _model.currentuserfriends =
                                                              await queryFriendsRecordOnce(
                                                            parent:
                                                                currentUserReference,
                                                            queryBuilder:
                                                                (friendsRecord) =>
                                                                    friendsRecord
                                                                        .where(
                                                              'FriendsUserRef',
                                                              isEqualTo:
                                                                  listViewCommentsCommentsRecord
                                                                      .commenterRef,
                                                            ),
                                                          );
                                                          if (_model.currentuserfriends !=
                                                                  null &&
                                                              (_model.currentuserfriends)!
                                                                  .isNotEmpty) {
                                                            context.pushNamed(
                                                              FriendsProfileWidget
                                                                  .routeName,
                                                              queryParameters: {
                                                                'friendsreference':
                                                                    serializeParam(
                                                                  listViewCommentsCommentsRecord
                                                                      .commenterRef,
                                                                  ParamType
                                                                      .DocumentReference,
                                                                ),
                                                              }.withoutNulls,
                                                            );
                                                          } else {
                                                            context.pushNamed(
                                                              UsersprofileWidget
                                                                  .routeName,
                                                              queryParameters: {
                                                                'usersRef':
                                                                    serializeParam(
                                                                  listViewCommentsCommentsRecord
                                                                      .commenterRef,
                                                                  ParamType
                                                                      .DocumentReference,
                                                                ),
                                                              }.withoutNulls,
                                                            );
                                                          }

                                                          safeSetState(() {});
                                                        },
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      24.0),
                                                          child: Image.network(
                                                            rowCommentsUsersRecord
                                                                .photoUrl,
                                                            width: 40.0,
                                                            height: 40.0,
                                                            fit: BoxFit.cover,
                                                            errorBuilder: (context,
                                                                    error,
                                                                    stackTrace) =>
                                                                Image.asset(
                                                              'assets/images/error_image.jpeg',
                                                              width: 40.0,
                                                              height: 40.0,
                                                              fit: BoxFit.cover,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Align(
                                                          alignment:
                                                              const AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              InkWell(
                                                                splashColor: Colors
                                                                    .transparent,
                                                                focusColor: Colors
                                                                    .transparent,
                                                                hoverColor: Colors
                                                                    .transparent,
                                                                highlightColor:
                                                                    Colors
                                                                        .transparent,
                                                                onTap:
                                                                    () async {
                                                                  // query user friends
                                                                  _model.nonuse =
                                                                      await queryFriendsRecordOnce(
                                                                    parent:
                                                                        currentUserReference,
                                                                    queryBuilder:
                                                                        (friendsRecord) =>
                                                                            friendsRecord.where(
                                                                      'FriendsUserRef',
                                                                      isEqualTo:
                                                                          listViewCommentsCommentsRecord
                                                                              .commenterRef,
                                                                    ),
                                                                  );
                                                                  if (_model.currentuserfriends !=
                                                                          null &&
                                                                      (_model.currentuserfriends)!
                                                                          .isNotEmpty) {
                                                                    context
                                                                        .pushNamed(
                                                                      FriendsProfileWidget
                                                                          .routeName,
                                                                      queryParameters:
                                                                          {
                                                                        'friendsreference':
                                                                            serializeParam(
                                                                          listViewCommentsCommentsRecord
                                                                              .commenterRef,
                                                                          ParamType
                                                                              .DocumentReference,
                                                                        ),
                                                                      }.withoutNulls,
                                                                    );
                                                                  } else {
                                                                    context
                                                                        .pushNamed(
                                                                      UsersprofileWidget
                                                                          .routeName,
                                                                      queryParameters:
                                                                          {
                                                                        'usersRef':
                                                                            serializeParam(
                                                                          listViewCommentsCommentsRecord
                                                                              .commenterRef,
                                                                          ParamType
                                                                              .DocumentReference,
                                                                        ),
                                                                      }.withoutNulls,
                                                                    );
                                                                  }

                                                                  safeSetState(
                                                                      () {});
                                                                },
                                                                child: Text(
                                                                  rowCommentsUsersRecord
                                                                      .displayName,
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .titleSmall
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondary,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                              Padding(
                                                                padding:
                                                                    const EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            15.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                child: Text(
                                                                  dateTimeFormat("relative", listViewCommentsCommentsRecord.createdAt),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.w200,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        color: const Color(
                                                                            0xFFC7C7C7),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w200,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Align(
                                                          alignment:
                                                              const AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          child: Text(
                                                            listViewCommentsCommentsRecord
                                                                .text,
                                                            maxLines: 3,
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w300,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondary,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w300,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                            overflow:
                                                                TextOverflow
                                                                    .clip,
                                                          ),
                                                        ),
                                                        InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            // reset
                                                            _model.selectedcommentref =
                                                                null;
                                                            _model.isananswer =
                                                                null;
                                                            _model.selectedAnswerRef =
                                                                null;
                                                            _model.clickedsubcomment =
                                                                false;
                                                            safeSetState(() {});
                                                            _model.selectedcommentref =
                                                                listViewCommentsCommentsRecord
                                                                    .reference;
                                                            _model.isananswer =
                                                                true;
                                                            _model.clickedsubcomment =
                                                                false;
                                                            safeSetState(() {});
                                                            // For text hint
                                                            _model.action1 =
                                                                await CommentsRecord
                                                                    .getDocumentOnce(
                                                                        _model
                                                                            .selectedcommentref!);
                                                            _model.commente =
                                                                await UsersRecord
                                                                    .getDocumentOnce(_model
                                                                        .action1!
                                                                        .commenterRef!);

                                                            safeSetState(() {});
                                                          },
                                                          child: Text(
                                                            'Answer',
                                                            textAlign: TextAlign
                                                                .center,
                                                            maxLines: 3,
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color:
                                                                      valueOrDefault<
                                                                          Color>(
                                                                    (_model.selectedcommentref == listViewCommentsCommentsRecord.reference) &&
                                                                            (_model.clickedsubcomment ==
                                                                                false)
                                                                        ? FlutterFlowTheme.of(context)
                                                                            .secondary
                                                                        : const Color(
                                                                            0xFF919191),
                                                                    const Color(
                                                                        0xFF919191),
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                            overflow:
                                                                TextOverflow
                                                                    .clip,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                                Padding(
                                                  padding: const EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 0.0, 15.0, 0.0),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      ToggleIcon(
                                                        onPressed: () async {
                                                          final likedByElement =
                                                              currentUserReference;
                                                          final likedByUpdate =
                                                              listViewCommentsCommentsRecord
                                                                      .likedBy
                                                                      .contains(
                                                                          likedByElement)
                                                                  ? FieldValue
                                                                      .arrayRemove([
                                                                      likedByElement
                                                                    ])
                                                                  : FieldValue
                                                                      .arrayUnion([
                                                                      likedByElement
                                                                    ]);
                                                          await listViewCommentsCommentsRecord
                                                              .reference
                                                              .update({
                                                            ...mapToFirestore(
                                                              {
                                                                'likedBy':
                                                                    likedByUpdate,
                                                              },
                                                            ),
                                                          });
                                                          _model.usersession2 =
                                                              await Sessions2Record
                                                                  .getDocumentOnce(
                                                                      widget
                                                                          .sessions2ref!);
                                                          // NewLike

                                                          await NewLikesRecord
                                                                  .createDoc(_model
                                                                      .usersession2!
                                                                      .parentReference)
                                                              .set(
                                                                  createNewLikesRecordData(
                                                            fromUserReference:
                                                                currentUserReference,
                                                            createdAt:
                                                                getCurrentTimestamp,
                                                            sessionPic: _model
                                                                .usersession2
                                                                ?.imageURL,
                                                            sessionReference:
                                                                widget
                                                                    .sessions2ref,
                                                          ));

                                                          await _model
                                                              .usersession2!
                                                              .parentReference
                                                              .update({
                                                            ...createUsersRecordData(
                                                              hasNewLikes: true,
                                                            ),
                                                            ...mapToFirestore(
                                                              {
                                                                'number_of_notifications':
                                                                    FieldValue
                                                                        .increment(
                                                                            1),
                                                              },
                                                            ),
                                                          });

                                                          safeSetState(() {});
                                                        },
                                                        value: listViewCommentsCommentsRecord
                                                            .likedBy
                                                            .contains(
                                                                currentUserReference),
                                                        onIcon: const Icon(
                                                          Icons.favorite_sharp,
                                                          color:
                                                              Color(0xFFD514C6),
                                                          size: 20.0,
                                                        ),
                                                        offIcon: Icon(
                                                          Icons.favorite_border,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryText,
                                                          size: 20.0,
                                                        ),
                                                      ),
                                                      Text(
                                                        valueOrDefault<String>(
                                                          listViewCommentsCommentsRecord
                                                              .likedBy.length
                                                              .toString(),
                                                          '0',
                                                        ),
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w300,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondary,
                                                                  fontSize:
                                                                      14.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w300,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            );
                                          },
                                        ),
                                      ),
                                      Align(
                                        alignment:
                                            const AlignmentDirectional(0.0, 0.0),
                                        child: Padding(
                                          padding:
                                              const EdgeInsetsDirectional.fromSTEB(
                                                  40.0, 0.0, 0.0, 0.0),
                                          child: StreamBuilder<
                                              List<AnswersRecord>>(
                                            stream: queryAnswersRecord(
                                              parent:
                                                  listViewCommentsCommentsRecord
                                                      .reference,
                                              queryBuilder: (answersRecord) =>
                                                  answersRecord
                                                      .orderBy('createdAt'),
                                            ),
                                            builder: (context, snapshot) {
                                              // Customize what your widget looks like when it's loading.
                                              if (!snapshot.hasData) {
                                                return Center(
                                                  child: SizedBox(
                                                    width: 50.0,
                                                    height: 50.0,
                                                    child:
                                                        CircularProgressIndicator(
                                                      valueColor:
                                                          AlwaysStoppedAnimation<
                                                              Color>(
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .primary,
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              }
                                              List<AnswersRecord>
                                                  listViewAnswerAnswersRecordList =
                                                  snapshot.data!;

                                              return ListView.builder(
                                                padding: EdgeInsets.zero,
                                                primary: false,
                                                shrinkWrap: true,
                                                scrollDirection: Axis.vertical,
                                                itemCount:
                                                    listViewAnswerAnswersRecordList
                                                        .length,
                                                itemBuilder: (context,
                                                    listViewAnswerIndex) {
                                                  final listViewAnswerAnswersRecord =
                                                      listViewAnswerAnswersRecordList[
                                                          listViewAnswerIndex];
                                                  return Padding(
                                                    padding:
                                                        const EdgeInsetsDirectional
                                                            .fromSTEB(15.0, 0.0,
                                                                0.0, 10.0),
                                                    child: StreamBuilder<
                                                        UsersRecord>(
                                                      stream: UsersRecord
                                                          .getDocument(
                                                              listViewAnswerAnswersRecord
                                                                  .answererRef!),
                                                      builder:
                                                          (context, snapshot) {
                                                        // Customize what your widget looks like when it's loading.
                                                        if (!snapshot.hasData) {
                                                          return Center(
                                                            child: SizedBox(
                                                              width: 50.0,
                                                              height: 50.0,
                                                              child:
                                                                  CircularProgressIndicator(
                                                                valueColor:
                                                                    AlwaysStoppedAnimation<
                                                                        Color>(
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .primary,
                                                                ),
                                                              ),
                                                            ),
                                                          );
                                                        }

                                                        final rowAnswerUsersRecord =
                                                            snapshot.data!;

                                                        return Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Padding(
                                                                  padding: const EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          10.0,
                                                                          0.0),
                                                                  child:
                                                                      InkWell(
                                                                    splashColor:
                                                                        Colors
                                                                            .transparent,
                                                                    focusColor:
                                                                        Colors
                                                                            .transparent,
                                                                    hoverColor:
                                                                        Colors
                                                                            .transparent,
                                                                    highlightColor:
                                                                        Colors
                                                                            .transparent,
                                                                    onTap:
                                                                        () async {
                                                                      // query user friends
                                                                      _model.currentuserfriends2 =
                                                                          await queryFriendsRecordOnce(
                                                                        parent:
                                                                            currentUserReference,
                                                                        queryBuilder:
                                                                            (friendsRecord) =>
                                                                                friendsRecord.where(
                                                                          'FriendsUserRef',
                                                                          isEqualTo:
                                                                              listViewAnswerAnswersRecord.answererRef,
                                                                        ),
                                                                      );
                                                                      if (_model.currentuserfriends2 !=
                                                                              null &&
                                                                          (_model.currentuserfriends2)!
                                                                              .isNotEmpty) {
                                                                        context
                                                                            .pushNamed(
                                                                          FriendsProfileWidget
                                                                              .routeName,
                                                                          queryParameters:
                                                                              {
                                                                            'friendsreference':
                                                                                serializeParam(
                                                                              listViewAnswerAnswersRecord.answererRef,
                                                                              ParamType.DocumentReference,
                                                                            ),
                                                                          }.withoutNulls,
                                                                        );
                                                                      } else {
                                                                        context
                                                                            .pushNamed(
                                                                          UsersprofileWidget
                                                                              .routeName,
                                                                          queryParameters:
                                                                              {
                                                                            'usersRef':
                                                                                serializeParam(
                                                                              listViewAnswerAnswersRecord.answererRef,
                                                                              ParamType.DocumentReference,
                                                                            ),
                                                                          }.withoutNulls,
                                                                        );
                                                                      }

                                                                      safeSetState(
                                                                          () {});
                                                                    },
                                                                    child:
                                                                        ClipRRect(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              24.0),
                                                                      child: Image
                                                                          .network(
                                                                        rowAnswerUsersRecord
                                                                            .photoUrl,
                                                                        width:
                                                                            40.0,
                                                                        height:
                                                                            40.0,
                                                                        fit: BoxFit
                                                                            .cover,
                                                                        errorBuilder: (context,
                                                                                error,
                                                                                stackTrace) =>
                                                                            Image.asset(
                                                                          'assets/images/error_image.jpeg',
                                                                          width:
                                                                              40.0,
                                                                          height:
                                                                              40.0,
                                                                          fit: BoxFit
                                                                              .cover,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                Column(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Align(
                                                                      alignment:
                                                                          const AlignmentDirectional(
                                                                              0.0,
                                                                              0.0),
                                                                      child:
                                                                          InkWell(
                                                                        splashColor:
                                                                            Colors.transparent,
                                                                        focusColor:
                                                                            Colors.transparent,
                                                                        hoverColor:
                                                                            Colors.transparent,
                                                                        highlightColor:
                                                                            Colors.transparent,
                                                                        onTap:
                                                                            () async {
                                                                          // query user friends
                                                                          _model.nonuse2 =
                                                                              await queryFriendsRecordOnce(
                                                                            parent:
                                                                                currentUserReference,
                                                                            queryBuilder: (friendsRecord) =>
                                                                                friendsRecord.where(
                                                                              'FriendsUserRef',
                                                                              isEqualTo: listViewAnswerAnswersRecord.answererRef,
                                                                            ),
                                                                          );
                                                                          if (_model.currentuserfriends2 != null &&
                                                                              (_model.currentuserfriends2)!.isNotEmpty) {
                                                                            context.pushNamed(
                                                                              FriendsProfileWidget.routeName,
                                                                              queryParameters: {
                                                                                'friendsreference': serializeParam(
                                                                                  listViewAnswerAnswersRecord.answererRef,
                                                                                  ParamType.DocumentReference,
                                                                                ),
                                                                              }.withoutNulls,
                                                                            );
                                                                          } else {
                                                                            context.pushNamed(
                                                                              UsersprofileWidget.routeName,
                                                                              queryParameters: {
                                                                                'usersRef': serializeParam(
                                                                                  listViewAnswerAnswersRecord.answererRef,
                                                                                  ParamType.DocumentReference,
                                                                                ),
                                                                              }.withoutNulls,
                                                                            );
                                                                          }

                                                                          safeSetState(
                                                                              () {});
                                                                        },
                                                                        child:
                                                                            Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          children: [
                                                                            Text(
                                                                              rowAnswerUsersRecord.displayName,
                                                                              style: FlutterFlowTheme.of(context).titleSmall.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FontWeight.w600,
                                                                                      fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                    ),
                                                                                    color: FlutterFlowTheme.of(context).secondary,
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                  ),
                                                                            ),
                                                                            Padding(
                                                                              padding: const EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 0.0, 0.0),
                                                                              child: Text(
                                                                                dateTimeFormat("relative", listViewAnswerAnswersRecord.createdAt),
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      font: GoogleFonts.inter(
                                                                                        fontWeight: FontWeight.w200,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                      color: const Color(0xFFC7C7C7),
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.w200,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Align(
                                                                      alignment:
                                                                          const AlignmentDirectional(
                                                                              0.0,
                                                                              0.0),
                                                                      child:
                                                                          Text(
                                                                        listViewAnswerAnswersRecord
                                                                            .text,
                                                                        maxLines:
                                                                            3,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FontWeight.w300,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: FlutterFlowTheme.of(context).secondary,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w300,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                        overflow:
                                                                            TextOverflow.clip,
                                                                      ),
                                                                    ),
                                                                    InkWell(
                                                                      splashColor:
                                                                          Colors
                                                                              .transparent,
                                                                      focusColor:
                                                                          Colors
                                                                              .transparent,
                                                                      hoverColor:
                                                                          Colors
                                                                              .transparent,
                                                                      highlightColor:
                                                                          Colors
                                                                              .transparent,
                                                                      onTap:
                                                                          () async {
                                                                        // reset
                                                                        _model.selectedcommentref =
                                                                            null;
                                                                        _model.isananswer =
                                                                            null;
                                                                        _model.selectedAnswerRef =
                                                                            null;
                                                                        _model.clickedsubcomment =
                                                                            false;
                                                                        safeSetState(
                                                                            () {});
                                                                        _model.selectedcommentref =
                                                                            listViewAnswerAnswersRecord.parentReference;
                                                                        _model.isananswer =
                                                                            true;
                                                                        _model.selectedAnswerRef =
                                                                            listViewAnswerAnswersRecord.reference;
                                                                        _model.clickedsubcomment =
                                                                            true;
                                                                        safeSetState(
                                                                            () {});
                                                                        // For text hint
                                                                        _model.action2 =
                                                                            await AnswersRecord.getDocumentOnce(_model.selectedAnswerRef!);
                                                                        _model.answerer = await UsersRecord.getDocumentOnce(_model
                                                                            .action2!
                                                                            .answererRef!);

                                                                        safeSetState(
                                                                            () {});
                                                                      },
                                                                      child:
                                                                          Text(
                                                                        'Answer',
                                                                        maxLines:
                                                                            3,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: valueOrDefault<Color>(
                                                                                (_model.selectedAnswerRef == listViewAnswerAnswersRecord.reference) && (_model.isananswer == true) ? FlutterFlowTheme.of(context).secondary : const Color(0xFF919191),
                                                                                const Color(0xFF919191),
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                        overflow:
                                                                            TextOverflow.clip,
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ],
                                                            ),
                                                            Padding(
                                                              padding:
                                                                  const EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          15.0,
                                                                          0.0),
                                                              child: Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  ToggleIcon(
                                                                    onPressed:
                                                                        () async {
                                                                      final likedByElement =
                                                                          currentUserReference;
                                                                      final likedByUpdate = listViewAnswerAnswersRecord
                                                                              .likedBy
                                                                              .contains(
                                                                                  likedByElement)
                                                                          ? FieldValue
                                                                              .arrayRemove([
                                                                              likedByElement
                                                                            ])
                                                                          : FieldValue
                                                                              .arrayUnion([
                                                                              likedByElement
                                                                            ]);
                                                                      await listViewAnswerAnswersRecord
                                                                          .reference
                                                                          .update({
                                                                        ...mapToFirestore(
                                                                          {
                                                                            'likedBy':
                                                                                likedByUpdate,
                                                                          },
                                                                        ),
                                                                      });
                                                                      _model.usersession3 =
                                                                          await Sessions2Record.getDocumentOnce(
                                                                              widget.sessions2ref!);

                                                                      await NewLikesRecord.createDoc(_model
                                                                              .usersession2!
                                                                              .parentReference)
                                                                          .set(
                                                                              createNewLikesRecordData(
                                                                        fromUserReference:
                                                                            currentUserReference,
                                                                        createdAt:
                                                                            getCurrentTimestamp,
                                                                        sessionPic: _model
                                                                            .usersession3
                                                                            ?.imageURL,
                                                                        sessionReference:
                                                                            widget.sessions2ref,
                                                                      ));

                                                                      await _model
                                                                          .usersession3!
                                                                          .parentReference
                                                                          .update({
                                                                        ...createUsersRecordData(
                                                                          hasNewLikes:
                                                                              true,
                                                                        ),
                                                                        ...mapToFirestore(
                                                                          {
                                                                            'number_of_notifications':
                                                                                FieldValue.increment(1),
                                                                          },
                                                                        ),
                                                                      });

                                                                      safeSetState(
                                                                          () {});
                                                                    },
                                                                    value: listViewAnswerAnswersRecord
                                                                        .likedBy
                                                                        .contains(
                                                                            currentUserReference),
                                                                    onIcon:
                                                                        const Icon(
                                                                      Icons
                                                                          .favorite_sharp,
                                                                      color: Color(
                                                                          0xFFD514C6),
                                                                      size:
                                                                          20.0,
                                                                    ),
                                                                    offIcon:
                                                                        Icon(
                                                                      Icons
                                                                          .favorite_border,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                      size:
                                                                          20.0,
                                                                    ),
                                                                  ),
                                                                  Text(
                                                                    valueOrDefault<
                                                                        String>(
                                                                      listViewAnswerAnswersRecord
                                                                          .likedBy
                                                                          .length
                                                                          .toString(),
                                                                      '0',
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FontWeight.w300,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondary,
                                                                          fontSize:
                                                                              14.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w300,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ],
                                                        );
                                                      },
                                                    ),
                                                  );
                                                },
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Align(
                  alignment: const AlignmentDirectional(0.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(
                            10.0, 0.0, 0.0, 25.0),
                        child: StreamBuilder<UsersRecord>(
                          stream:
                              UsersRecord.getDocument(currentUserReference!),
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

                            final imageUsersRecord = snapshot.data!;

                            return ClipRRect(
                              borderRadius: BorderRadius.circular(24.0),
                              child: Image.network(
                                imageUsersRecord.photoUrl,
                                width: 40.0,
                                height: 40.0,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    Image.asset(
                                  'assets/images/error_image.jpeg',
                                  width: 40.0,
                                  height: 40.0,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      Expanded(
                        child: Align(
                          alignment: const AlignmentDirectional(0.0, 1.0),
                          child: Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                15.0, 0.0, 0.0, 0.0),
                            child: SizedBox(
                              width: 270.0,
                              child: TextFormField(
                                controller: _model.commentsFieldTextController,
                                focusNode: _model.commentsFieldFocusNode,
                                autofocus: _model.isananswer != null,
                                enabled: true,
                                obscureText: false,
                                decoration: InputDecoration(
                                  isDense: true,
                                  labelStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .secondary,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontStyle,
                                      ),
                                  hintText: () {
                                    if ((_model.selectedcommentref != null) &&
                                        (_model.clickedsubcomment == false)) {
                                      return 'Answer @${_model.commente?.displayName}';
                                    } else if (_model.selectedAnswerRef !=
                                        null) {
                                      return 'Answer @${_model.answerer?.displayName}';
                                    } else {
                                      return 'What do you think ?';
                                    }
                                  }(),
                                  hintStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .secondary,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontStyle,
                                      ),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: FlutterFlowTheme.of(context)
                                          .secondary,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: FlutterFlowTheme.of(context)
                                          .secondary,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: FlutterFlowTheme.of(context).error,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: FlutterFlowTheme.of(context).error,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  filled: true,
                                  fillColor:
                                      FlutterFlowTheme.of(context).primary,
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .secondary,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                maxLines: 3,
                                minLines: 1,
                                maxLength: 78,
                                maxLengthEnforcement:
                                    MaxLengthEnforcement.enforced,
                                keyboardType: TextInputType.multiline,
                                cursorColor:
                                    FlutterFlowTheme.of(context).secondary,
                                enableInteractiveSelection: true,
                                validator: _model
                                    .commentsFieldTextControllerValidator
                                    .asValidator(context),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: const AlignmentDirectional(0.77, 0.93),
                        child: Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 10.0, 15.0),
                          child: FlutterFlowIconButton(
                            borderColor: FlutterFlowTheme.of(context).primary,
                            borderRadius: 26.0,
                            borderWidth: 1.0,
                            buttonSize: 40.0,
                            fillColor: FlutterFlowTheme.of(context).primary,
                            icon: Icon(
                              Icons.done_sharp,
                              color: FlutterFlowTheme.of(context).secondary,
                              size: 20.0,
                            ),
                            onPressed: () async {
                              if (_model.commentsFieldTextController.text !=
                                      '') {
                                // session of user
                                _model.sessionofuser =
                                    await Sessions2Record.getDocumentOnce(
                                        widget.sessions2ref!);
                                if (_model.isananswer == true) {
                                  // Answers

                                  await AnswersRecord.createDoc(
                                          _model.selectedcommentref!)
                                      .set(createAnswersRecordData(
                                    text: functions.wrapTextEveryNChars(
                                        _model.commentsFieldTextController.text,
                                        25),
                                    createdAt: getCurrentTimestamp,
                                    answererRef: currentUserReference,
                                    likes: 0,
                                    commentRef: _model.selectedcommentref,
                                  ));
                                  // NewComment

                                  await NewCommentsRecord.createDoc(
                                          _model.sessionofuser!.parentReference)
                                      .set(createNewCommentsRecordData(
                                    fromUserReference: currentUserReference,
                                    createdAt: getCurrentTimestamp,
                                    content:
                                        _model.commentsFieldTextController.text,
                                    sessionPic: _model.sessionofuser?.imageURL,
                                    sessionReference: widget.sessions2ref,
                                  ));
                                  safeSetState(() {
                                    _model.commentsFieldTextController?.clear();
                                  });
                                  // reset
                                  _model.selectedcommentref = null;
                                  _model.isananswer = null;
                                  _model.selectedAnswerRef = null;
                                  safeSetState(() {});
                                } else {
                                  // Comments

                                  await CommentsRecord.collection
                                      .doc()
                                      .set(createCommentsRecordData(
                                        sessionRef: widget.sessions2ref,
                                        createdAt: getCurrentTimestamp,
                                        commenterRef: currentUserReference,
                                        text: functions.wrapTextEveryNChars(
                                            _model.commentsFieldTextController
                                                .text,
                                            29),
                                      ));

                                  await NewCommentsRecord.createDoc(
                                          _model.sessionofuser!.parentReference)
                                      .set(createNewCommentsRecordData(
                                    fromUserReference: currentUserReference,
                                    createdAt: getCurrentTimestamp,
                                    content:
                                        _model.commentsFieldTextController.text,
                                    sessionPic: _model.sessionofuser?.imageURL,
                                    sessionReference: widget.sessions2ref,
                                  ));
                                  safeSetState(() {
                                    _model.commentsFieldTextController?.clear();
                                  });
                                  _model.selectedcommentref = null;
                                  _model.isananswer = null;
                                  _model.selectedAnswerRef = null;
                                  safeSetState(() {});
                                }

                                await _model.sessionofuser!.parentReference
                                    .update({
                                  ...createUsersRecordData(
                                    hasNewComments: true,
                                  ),
                                  ...mapToFirestore(
                                    {
                                      'number_of_notifications':
                                          FieldValue.increment(1),
                                    },
                                  ),
                                });
                              }

                              safeSetState(() {});
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
