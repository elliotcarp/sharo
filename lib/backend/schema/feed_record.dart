import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FeedRecord extends FirestoreRecord {
  FeedRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "ownerid" field.
  String? _ownerid;
  String get ownerid => _ownerid ?? '';
  bool hasOwnerid() => _ownerid != null;

  // "sessionRef" field.
  DocumentReference? _sessionRef;
  DocumentReference? get sessionRef => _sessionRef;
  bool hasSessionRef() => _sessionRef != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _ownerid = snapshotData['ownerid'] as String?;
    _sessionRef = snapshotData['sessionRef'] as DocumentReference?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('feed')
          : FirebaseFirestore.instance.collectionGroup('feed');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('feed').doc(id);

  static Stream<FeedRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => FeedRecord.fromSnapshot(s));

  static Future<FeedRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => FeedRecord.fromSnapshot(s));

  static FeedRecord fromSnapshot(DocumentSnapshot snapshot) => FeedRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static FeedRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      FeedRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'FeedRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is FeedRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createFeedRecordData({
  String? ownerid,
  DocumentReference? sessionRef,
  DateTime? createdAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'ownerid': ownerid,
      'sessionRef': sessionRef,
      'createdAt': createdAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class FeedRecordDocumentEquality implements Equality<FeedRecord> {
  const FeedRecordDocumentEquality();

  @override
  bool equals(FeedRecord? e1, FeedRecord? e2) {
    return e1?.ownerid == e2?.ownerid &&
        e1?.sessionRef == e2?.sessionRef &&
        e1?.createdAt == e2?.createdAt;
  }

  @override
  int hash(FeedRecord? e) =>
      const ListEquality().hash([e?.ownerid, e?.sessionRef, e?.createdAt]);

  @override
  bool isValidKey(Object? o) => o is FeedRecord;
}
