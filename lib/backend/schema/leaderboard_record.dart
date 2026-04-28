import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class LeaderboardRecord extends FirestoreRecord {
  LeaderboardRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "friendId" field.
  String? _friendId;
  String get friendId => _friendId ?? '';
  bool hasFriendId() => _friendId != null;

  // "displayName" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photoUrl" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "weekMinutes" field.
  int? _weekMinutes;
  int get weekMinutes => _weekMinutes ?? 0;
  bool hasWeekMinutes() => _weekMinutes != null;

  // "totalminutes" field.
  double? _totalminutes;
  double get totalminutes => _totalminutes ?? 0.0;
  bool hasTotalminutes() => _totalminutes != null;

  // "weekKey" field.
  String? _weekKey;
  String get weekKey => _weekKey ?? '';
  bool hasWeekKey() => _weekKey != null;

  // "updateAt" field.
  DateTime? _updateAt;
  DateTime? get updateAt => _updateAt;
  bool hasUpdateAt() => _updateAt != null;

  // "monthKey" field.
  String? _monthKey;
  String get monthKey => _monthKey ?? '';
  bool hasMonthKey() => _monthKey != null;

  // "friendreference" field.
  DocumentReference? _friendreference;
  DocumentReference? get friendreference => _friendreference;
  bool hasFriendreference() => _friendreference != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _friendId = snapshotData['friendId'] as String?;
    _displayName = snapshotData['displayName'] as String?;
    _photoUrl = snapshotData['photoUrl'] as String?;
    _weekMinutes = castToType<int>(snapshotData['weekMinutes']);
    _totalminutes = castToType<double>(snapshotData['totalminutes']);
    _weekKey = snapshotData['weekKey'] as String?;
    _updateAt = snapshotData['updateAt'] as DateTime?;
    _monthKey = snapshotData['monthKey'] as String?;
    _friendreference = snapshotData['friendreference'] as DocumentReference?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('leaderboard')
          : FirebaseFirestore.instance.collectionGroup('leaderboard');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('leaderboard').doc(id);

  static Stream<LeaderboardRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => LeaderboardRecord.fromSnapshot(s));

  static Future<LeaderboardRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => LeaderboardRecord.fromSnapshot(s));

  static LeaderboardRecord fromSnapshot(DocumentSnapshot snapshot) =>
      LeaderboardRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static LeaderboardRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      LeaderboardRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'LeaderboardRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is LeaderboardRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createLeaderboardRecordData({
  String? friendId,
  String? displayName,
  String? photoUrl,
  int? weekMinutes,
  double? totalminutes,
  String? weekKey,
  DateTime? updateAt,
  String? monthKey,
  DocumentReference? friendreference,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'friendId': friendId,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'weekMinutes': weekMinutes,
      'totalminutes': totalminutes,
      'weekKey': weekKey,
      'updateAt': updateAt,
      'monthKey': monthKey,
      'friendreference': friendreference,
    }.withoutNulls,
  );

  return firestoreData;
}

class LeaderboardRecordDocumentEquality implements Equality<LeaderboardRecord> {
  const LeaderboardRecordDocumentEquality();

  @override
  bool equals(LeaderboardRecord? e1, LeaderboardRecord? e2) {
    return e1?.friendId == e2?.friendId &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.weekMinutes == e2?.weekMinutes &&
        e1?.totalminutes == e2?.totalminutes &&
        e1?.weekKey == e2?.weekKey &&
        e1?.updateAt == e2?.updateAt &&
        e1?.monthKey == e2?.monthKey &&
        e1?.friendreference == e2?.friendreference;
  }

  @override
  int hash(LeaderboardRecord? e) => const ListEquality().hash([
        e?.friendId,
        e?.displayName,
        e?.photoUrl,
        e?.weekMinutes,
        e?.totalminutes,
        e?.weekKey,
        e?.updateAt,
        e?.monthKey,
        e?.friendreference
      ]);

  @override
  bool isValidKey(Object? o) => o is LeaderboardRecord;
}
