import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class NewCommentsRecord extends FirestoreRecord {
  NewCommentsRecord._(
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

  // "content" field.
  String? _content;
  String get content => _content ?? '';
  bool hasContent() => _content != null;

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
    _content = snapshotData['content'] as String?;
    _sessionPic = snapshotData['SessionPic'] as String?;
    _sessionReference = snapshotData['SessionReference'] as DocumentReference?;
    _status = snapshotData['status'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('NewComments')
          : FirebaseFirestore.instance.collectionGroup('NewComments');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('NewComments').doc(id);

  static Stream<NewCommentsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => NewCommentsRecord.fromSnapshot(s));

  static Future<NewCommentsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => NewCommentsRecord.fromSnapshot(s));

  static NewCommentsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      NewCommentsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static NewCommentsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      NewCommentsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'NewCommentsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is NewCommentsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createNewCommentsRecordData({
  DocumentReference? fromUserReference,
  DateTime? createdAt,
  String? content,
  String? sessionPic,
  DocumentReference? sessionReference,
  String? status,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'FromUserReference': fromUserReference,
      'CreatedAt': createdAt,
      'content': content,
      'SessionPic': sessionPic,
      'SessionReference': sessionReference,
      'status': status,
    }.withoutNulls,
  );

  return firestoreData;
}

class NewCommentsRecordDocumentEquality implements Equality<NewCommentsRecord> {
  const NewCommentsRecordDocumentEquality();

  @override
  bool equals(NewCommentsRecord? e1, NewCommentsRecord? e2) {
    return e1?.fromUserReference == e2?.fromUserReference &&
        e1?.createdAt == e2?.createdAt &&
        e1?.content == e2?.content &&
        e1?.sessionPic == e2?.sessionPic &&
        e1?.sessionReference == e2?.sessionReference &&
        e1?.status == e2?.status;
  }

  @override
  int hash(NewCommentsRecord? e) => const ListEquality().hash([
        e?.fromUserReference,
        e?.createdAt,
        e?.content,
        e?.sessionPic,
        e?.sessionReference,
        e?.status
      ]);

  @override
  bool isValidKey(Object? o) => o is NewCommentsRecord;
}
