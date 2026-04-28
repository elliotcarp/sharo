import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class NewSessionLikeRecord extends FirestoreRecord {
  NewSessionLikeRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "FromUserReference" field.
  DocumentReference? _fromUserReference;
  DocumentReference? get fromUserReference => _fromUserReference;
  bool hasFromUserReference() => _fromUserReference != null;

  // "CreatedAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "SessionPic" field.
  String? _sessionPic;
  String get sessionPic => _sessionPic ?? '';
  bool hasSessionPic() => _sessionPic != null;

  // "SessionReference" field.
  DocumentReference? _sessionReference;
  DocumentReference? get sessionReference => _sessionReference;
  bool hasSessionReference() => _sessionReference != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _fromUserReference =
        snapshotData['FromUserReference'] as DocumentReference?;
    _createdAt = snapshotData['CreatedAt'] as DateTime?;
    _sessionPic = snapshotData['SessionPic'] as String?;
    _sessionReference = snapshotData['SessionReference'] as DocumentReference?;
    _status = snapshotData['status'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('NewSessionLike')
          : FirebaseFirestore.instance.collectionGroup('NewSessionLike');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('NewSessionLike').doc(id);

  static Stream<NewSessionLikeRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => NewSessionLikeRecord.fromSnapshot(s));

  static Future<NewSessionLikeRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => NewSessionLikeRecord.fromSnapshot(s));

  static NewSessionLikeRecord fromSnapshot(DocumentSnapshot snapshot) =>
      NewSessionLikeRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static NewSessionLikeRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      NewSessionLikeRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'NewSessionLikeRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is NewSessionLikeRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createNewSessionLikeRecordData({
  DocumentReference? fromUserReference,
  DateTime? createdAt,
  String? sessionPic,
  DocumentReference? sessionReference,
  String? status,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'FromUserReference': fromUserReference,
      'CreatedAt': createdAt,
      'SessionPic': sessionPic,
      'SessionReference': sessionReference,
      'status': status,
    }.withoutNulls,
  );

  return firestoreData;
}

class NewSessionLikeRecordDocumentEquality
    implements Equality<NewSessionLikeRecord> {
  const NewSessionLikeRecordDocumentEquality();

  @override
  bool equals(NewSessionLikeRecord? e1, NewSessionLikeRecord? e2) {
    return e1?.fromUserReference == e2?.fromUserReference &&
        e1?.createdAt == e2?.createdAt &&
        e1?.sessionPic == e2?.sessionPic &&
        e1?.sessionReference == e2?.sessionReference &&
        e1?.status == e2?.status;
  }

  @override
  int hash(NewSessionLikeRecord? e) => const ListEquality().hash([
        e?.fromUserReference,
        e?.createdAt,
        e?.sessionPic,
        e?.sessionReference,
        e?.status
      ]);

  @override
  bool isValidKey(Object? o) => o is NewSessionLikeRecord;
}
