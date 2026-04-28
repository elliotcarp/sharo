import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "username" field.
  String? _username;
  String get username => _username ?? '';
  bool hasUsername() => _username != null;

  // "bio" field.
  String? _bio;
  String get bio => _bio ?? '';
  bool hasBio() => _bio != null;

  // "school" field.
  String? _school;
  String get school => _school ?? '';
  bool hasSchool() => _school != null;

  // "updatedAt" field.
  DateTime? _updatedAt;
  DateTime? get updatedAt => _updatedAt;
  bool hasUpdatedAt() => _updatedAt != null;

  // "totalMinutesWorked" field.
  double? _totalMinutesWorked;
  double get totalMinutesWorked => _totalMinutesWorked ?? 0.0;
  bool hasTotalMinutesWorked() => _totalMinutesWorked != null;

  // "totalSessionsCount" field.
  int? _totalSessionsCount;
  int get totalSessionsCount => _totalSessionsCount ?? 0;
  bool hasTotalSessionsCount() => _totalSessionsCount != null;

  // "lastActiveAt" field.
  DateTime? _lastActiveAt;
  DateTime? get lastActiveAt => _lastActiveAt;
  bool hasLastActiveAt() => _lastActiveAt != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "number_of_friends" field.
  int? _numberOfFriends;
  int get numberOfFriends => _numberOfFriends ?? 0;
  bool hasNumberOfFriends() => _numberOfFriends != null;

  // "number_of_notifications" field.
  int? _numberOfNotifications;
  int get numberOfNotifications => _numberOfNotifications ?? 0;
  bool hasNumberOfNotifications() => _numberOfNotifications != null;

  // "selfLeaderboardRef" field.
  DocumentReference? _selfLeaderboardRef;
  DocumentReference? get selfLeaderboardRef => _selfLeaderboardRef;
  bool hasSelfLeaderboardRef() => _selfLeaderboardRef != null;

  // "hasonboard" field.
  bool? _hasonboard;
  bool get hasonboard => _hasonboard ?? false;
  bool hasHasonboard() => _hasonboard != null;

  // "hasfriendsrequest" field.
  bool? _hasfriendsrequest;
  bool get hasfriendsrequest => _hasfriendsrequest ?? false;
  bool hasHasfriendsrequest() => _hasfriendsrequest != null;

  // "hasNewLikes" field.
  bool? _hasNewLikes;
  bool get hasNewLikes => _hasNewLikes ?? false;
  bool hasHasNewLikes() => _hasNewLikes != null;

  // "hasNewComments" field.
  bool? _hasNewComments;
  bool get hasNewComments => _hasNewComments ?? false;
  bool hasHasNewComments() => _hasNewComments != null;

  // "hasNewSessionLike" field.
  bool? _hasNewSessionLike;
  bool get hasNewSessionLike => _hasNewSessionLike ?? false;
  bool hasHasNewSessionLike() => _hasNewSessionLike != null;

  // "IsWalktroughDone" field.
  bool? _isWalktroughDone;
  bool get isWalktroughDone => _isWalktroughDone ?? false;
  bool hasIsWalktroughDone() => _isWalktroughDone != null;

  // "IsFeedWalktroughDone" field.
  bool? _isFeedWalktroughDone;
  bool get isFeedWalktroughDone => _isFeedWalktroughDone ?? false;
  bool hasIsFeedWalktroughDone() => _isFeedWalktroughDone != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _username = snapshotData['username'] as String?;
    _bio = snapshotData['bio'] as String?;
    _school = snapshotData['school'] as String?;
    _updatedAt = snapshotData['updatedAt'] as DateTime?;
    _totalMinutesWorked =
        castToType<double>(snapshotData['totalMinutesWorked']);
    _totalSessionsCount = castToType<int>(snapshotData['totalSessionsCount']);
    _lastActiveAt = snapshotData['lastActiveAt'] as DateTime?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _numberOfFriends = castToType<int>(snapshotData['number_of_friends']);
    _numberOfNotifications =
        castToType<int>(snapshotData['number_of_notifications']);
    _selfLeaderboardRef =
        snapshotData['selfLeaderboardRef'] as DocumentReference?;
    _hasonboard = snapshotData['hasonboard'] as bool?;
    _hasfriendsrequest = snapshotData['hasfriendsrequest'] as bool?;
    _hasNewLikes = snapshotData['hasNewLikes'] as bool?;
    _hasNewComments = snapshotData['hasNewComments'] as bool?;
    _hasNewSessionLike = snapshotData['hasNewSessionLike'] as bool?;
    _isWalktroughDone = snapshotData['IsWalktroughDone'] as bool?;
    _isFeedWalktroughDone = snapshotData['IsFeedWalktroughDone'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  String? displayName,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  String? username,
  String? bio,
  String? school,
  DateTime? updatedAt,
  double? totalMinutesWorked,
  int? totalSessionsCount,
  DateTime? lastActiveAt,
  String? photoUrl,
  int? numberOfFriends,
  int? numberOfNotifications,
  DocumentReference? selfLeaderboardRef,
  bool? hasonboard,
  bool? hasfriendsrequest,
  bool? hasNewLikes,
  bool? hasNewComments,
  bool? hasNewSessionLike,
  bool? isWalktroughDone,
  bool? isFeedWalktroughDone,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'display_name': displayName,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'username': username,
      'bio': bio,
      'school': school,
      'updatedAt': updatedAt,
      'totalMinutesWorked': totalMinutesWorked,
      'totalSessionsCount': totalSessionsCount,
      'lastActiveAt': lastActiveAt,
      'photo_url': photoUrl,
      'number_of_friends': numberOfFriends,
      'number_of_notifications': numberOfNotifications,
      'selfLeaderboardRef': selfLeaderboardRef,
      'hasonboard': hasonboard,
      'hasfriendsrequest': hasfriendsrequest,
      'hasNewLikes': hasNewLikes,
      'hasNewComments': hasNewComments,
      'hasNewSessionLike': hasNewSessionLike,
      'IsWalktroughDone': isWalktroughDone,
      'IsFeedWalktroughDone': isFeedWalktroughDone,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    return e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.username == e2?.username &&
        e1?.bio == e2?.bio &&
        e1?.school == e2?.school &&
        e1?.updatedAt == e2?.updatedAt &&
        e1?.totalMinutesWorked == e2?.totalMinutesWorked &&
        e1?.totalSessionsCount == e2?.totalSessionsCount &&
        e1?.lastActiveAt == e2?.lastActiveAt &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.numberOfFriends == e2?.numberOfFriends &&
        e1?.numberOfNotifications == e2?.numberOfNotifications &&
        e1?.selfLeaderboardRef == e2?.selfLeaderboardRef &&
        e1?.hasonboard == e2?.hasonboard &&
        e1?.hasfriendsrequest == e2?.hasfriendsrequest &&
        e1?.hasNewLikes == e2?.hasNewLikes &&
        e1?.hasNewComments == e2?.hasNewComments &&
        e1?.hasNewSessionLike == e2?.hasNewSessionLike &&
        e1?.isWalktroughDone == e2?.isWalktroughDone &&
        e1?.isFeedWalktroughDone == e2?.isFeedWalktroughDone;
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.displayName,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.username,
        e?.bio,
        e?.school,
        e?.updatedAt,
        e?.totalMinutesWorked,
        e?.totalSessionsCount,
        e?.lastActiveAt,
        e?.photoUrl,
        e?.numberOfFriends,
        e?.numberOfNotifications,
        e?.selfLeaderboardRef,
        e?.hasonboard,
        e?.hasfriendsrequest,
        e?.hasNewLikes,
        e?.hasNewComments,
        e?.hasNewSessionLike,
        e?.isWalktroughDone,
        e?.isFeedWalktroughDone
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
