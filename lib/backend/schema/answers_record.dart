import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AnswersRecord extends FirestoreRecord {
  AnswersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "text" field.
  String? _text;
  String get text => _text ?? '';
  bool hasText() => _text != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "answererRef" field.
  DocumentReference? _answererRef;
  DocumentReference? get answererRef => _answererRef;
  bool hasAnswererRef() => _answererRef != null;

  // "likes" field.
  int? _likes;
  int get likes => _likes ?? 0;
  bool hasLikes() => _likes != null;

  // "commentRef" field.
  DocumentReference? _commentRef;
  DocumentReference? get commentRef => _commentRef;
  bool hasCommentRef() => _commentRef != null;

  // "likedBy" field.
  List<DocumentReference>? _likedBy;
  List<DocumentReference> get likedBy => _likedBy ?? const [];
  bool hasLikedBy() => _likedBy != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _text = snapshotData['text'] as String?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _answererRef = snapshotData['answererRef'] as DocumentReference?;
    _likes = castToType<int>(snapshotData['likes']);
    _commentRef = snapshotData['commentRef'] as DocumentReference?;
    _likedBy = getDataList(snapshotData['likedBy']);
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('answers')
          : FirebaseFirestore.instance.collectionGroup('answers');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('answers').doc(id);

  static Stream<AnswersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => AnswersRecord.fromSnapshot(s));

  static Future<AnswersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => AnswersRecord.fromSnapshot(s));

  static AnswersRecord fromSnapshot(DocumentSnapshot snapshot) =>
      AnswersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static AnswersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      AnswersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'AnswersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is AnswersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createAnswersRecordData({
  String? text,
  DateTime? createdAt,
  DocumentReference? answererRef,
  int? likes,
  DocumentReference? commentRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'text': text,
      'createdAt': createdAt,
      'answererRef': answererRef,
      'likes': likes,
      'commentRef': commentRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class AnswersRecordDocumentEquality implements Equality<AnswersRecord> {
  const AnswersRecordDocumentEquality();

  @override
  bool equals(AnswersRecord? e1, AnswersRecord? e2) {
    const listEquality = ListEquality();
    return e1?.text == e2?.text &&
        e1?.createdAt == e2?.createdAt &&
        e1?.answererRef == e2?.answererRef &&
        e1?.likes == e2?.likes &&
        e1?.commentRef == e2?.commentRef &&
        listEquality.equals(e1?.likedBy, e2?.likedBy);
  }

  @override
  int hash(AnswersRecord? e) => const ListEquality().hash([
        e?.text,
        e?.createdAt,
        e?.answererRef,
        e?.likes,
        e?.commentRef,
        e?.likedBy
      ]);

  @override
  bool isValidKey(Object? o) => o is AnswersRecord;
}
