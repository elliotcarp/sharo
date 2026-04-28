import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CommentsRecord extends FirestoreRecord {
  CommentsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "sessionRef" field.
  DocumentReference? _sessionRef;
  DocumentReference? get sessionRef => _sessionRef;
  bool hasSessionRef() => _sessionRef != null;

  // "text" field.
  String? _text;
  String get text => _text ?? '';
  bool hasText() => _text != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "CommenterRef" field.
  DocumentReference? _commenterRef;
  DocumentReference? get commenterRef => _commenterRef;
  bool hasCommenterRef() => _commenterRef != null;

  // "likes" field.
  int? _likes;
  int get likes => _likes ?? 0;
  bool hasLikes() => _likes != null;

  // "likedBy" field.
  List<DocumentReference>? _likedBy;
  List<DocumentReference> get likedBy => _likedBy ?? const [];
  bool hasLikedBy() => _likedBy != null;

  void _initializeFields() {
    _sessionRef = snapshotData['sessionRef'] as DocumentReference?;
    _text = snapshotData['text'] as String?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _commenterRef = snapshotData['CommenterRef'] as DocumentReference?;
    _likes = castToType<int>(snapshotData['likes']);
    _likedBy = getDataList(snapshotData['likedBy']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('comments');

  static Stream<CommentsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CommentsRecord.fromSnapshot(s));

  static Future<CommentsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CommentsRecord.fromSnapshot(s));

  static CommentsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CommentsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CommentsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CommentsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CommentsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CommentsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCommentsRecordData({
  DocumentReference? sessionRef,
  String? text,
  DateTime? createdAt,
  DocumentReference? commenterRef,
  int? likes,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'sessionRef': sessionRef,
      'text': text,
      'createdAt': createdAt,
      'CommenterRef': commenterRef,
      'likes': likes,
    }.withoutNulls,
  );

  return firestoreData;
}

class CommentsRecordDocumentEquality implements Equality<CommentsRecord> {
  const CommentsRecordDocumentEquality();

  @override
  bool equals(CommentsRecord? e1, CommentsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.sessionRef == e2?.sessionRef &&
        e1?.text == e2?.text &&
        e1?.createdAt == e2?.createdAt &&
        e1?.commenterRef == e2?.commenterRef &&
        e1?.likes == e2?.likes &&
        listEquality.equals(e1?.likedBy, e2?.likedBy);
  }

  @override
  int hash(CommentsRecord? e) => const ListEquality().hash([
        e?.sessionRef,
        e?.text,
        e?.createdAt,
        e?.commenterRef,
        e?.likes,
        e?.likedBy
      ]);

  @override
  bool isValidKey(Object? o) => o is CommentsRecord;
}
