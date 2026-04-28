import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FriendsRequestRecord extends FirestoreRecord {
  FriendsRequestRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "fromUserId" field.
  String? _fromUserId;
  String get fromUserId => _fromUserId ?? '';
  bool hasFromUserId() => _fromUserId != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "toUserId" field.
  String? _toUserId;
  String get toUserId => _toUserId ?? '';
  bool hasToUserId() => _toUserId != null;

  // "display_name_of_sender" field.
  String? _displayNameOfSender;
  String get displayNameOfSender => _displayNameOfSender ?? '';
  bool hasDisplayNameOfSender() => _displayNameOfSender != null;

  // "profil_picture_of_sender" field.
  String? _profilPictureOfSender;
  String get profilPictureOfSender => _profilPictureOfSender ?? '';
  bool hasProfilPictureOfSender() => _profilPictureOfSender != null;

  // "username_of_sender" field.
  String? _usernameOfSender;
  String get usernameOfSender => _usernameOfSender ?? '';
  bool hasUsernameOfSender() => _usernameOfSender != null;

  // "fromUserRef" field.
  DocumentReference? _fromUserRef;
  DocumentReference? get fromUserRef => _fromUserRef;
  bool hasFromUserRef() => _fromUserRef != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _fromUserId = snapshotData['fromUserId'] as String?;
    _status = snapshotData['status'] as String?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _toUserId = snapshotData['toUserId'] as String?;
    _displayNameOfSender = snapshotData['display_name_of_sender'] as String?;
    _profilPictureOfSender =
        snapshotData['profil_picture_of_sender'] as String?;
    _usernameOfSender = snapshotData['username_of_sender'] as String?;
    _fromUserRef = snapshotData['fromUserRef'] as DocumentReference?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('friendsRequest')
          : FirebaseFirestore.instance.collectionGroup('friendsRequest');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('friendsRequest').doc(id);

  static Stream<FriendsRequestRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => FriendsRequestRecord.fromSnapshot(s));

  static Future<FriendsRequestRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => FriendsRequestRecord.fromSnapshot(s));

  static FriendsRequestRecord fromSnapshot(DocumentSnapshot snapshot) =>
      FriendsRequestRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static FriendsRequestRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      FriendsRequestRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'FriendsRequestRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is FriendsRequestRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createFriendsRequestRecordData({
  String? fromUserId,
  String? status,
  DateTime? createdAt,
  String? toUserId,
  String? displayNameOfSender,
  String? profilPictureOfSender,
  String? usernameOfSender,
  DocumentReference? fromUserRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'fromUserId': fromUserId,
      'status': status,
      'createdAt': createdAt,
      'toUserId': toUserId,
      'display_name_of_sender': displayNameOfSender,
      'profil_picture_of_sender': profilPictureOfSender,
      'username_of_sender': usernameOfSender,
      'fromUserRef': fromUserRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class FriendsRequestRecordDocumentEquality
    implements Equality<FriendsRequestRecord> {
  const FriendsRequestRecordDocumentEquality();

  @override
  bool equals(FriendsRequestRecord? e1, FriendsRequestRecord? e2) {
    return e1?.fromUserId == e2?.fromUserId &&
        e1?.status == e2?.status &&
        e1?.createdAt == e2?.createdAt &&
        e1?.toUserId == e2?.toUserId &&
        e1?.displayNameOfSender == e2?.displayNameOfSender &&
        e1?.profilPictureOfSender == e2?.profilPictureOfSender &&
        e1?.usernameOfSender == e2?.usernameOfSender &&
        e1?.fromUserRef == e2?.fromUserRef;
  }

  @override
  int hash(FriendsRequestRecord? e) => const ListEquality().hash([
        e?.fromUserId,
        e?.status,
        e?.createdAt,
        e?.toUserId,
        e?.displayNameOfSender,
        e?.profilPictureOfSender,
        e?.usernameOfSender,
        e?.fromUserRef
      ]);

  @override
  bool isValidKey(Object? o) => o is FriendsRequestRecord;
}
