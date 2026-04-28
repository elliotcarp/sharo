import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class NewLikesRecord extends FirestoreRecord {
  NewLikesRecord._(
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
          ? parent.collection('NewLikes')
          : FirebaseFirestore.instance.collectionGroup('NewLikes');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('NewLikes').doc(id);

  static Stream<NewLikesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => NewLikesRecord.fromSnapshot(s));

  static Future<NewLikesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => NewLikesRecord.fromSnapshot(s));

  static NewLikesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      NewLikesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static NewLikesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      NewLikesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'NewLikesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is NewLikesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createNewLikesRecordData({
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

class NewLikesRecordDocumentEquality implements Equality<NewLikesRecord> {
  const NewLikesRecordDocumentEquality();

  @override
  bool equals(NewLikesRecord? e1, NewLikesRecord? e2) {
    return e1?.fromUserReference == e2?.fromUserReference &&
        e1?.createdAt == e2?.createdAt &&
        e1?.sessionPic == e2?.sessionPic &&
        e1?.sessionReference == e2?.sessionReference &&
        e1?.status == e2?.status;
  }

  @override
  int hash(NewLikesRecord? e) => const ListEquality().hash([
        e?.fromUserReference,
        e?.createdAt,
        e?.sessionPic,
        e?.sessionReference,
        e?.status
      ]);

  @override
  bool isValidKey(Object? o) => o is NewLikesRecord;
}
