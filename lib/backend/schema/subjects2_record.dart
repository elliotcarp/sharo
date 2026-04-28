import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class Subjects2Record extends FirestoreRecord {
  Subjects2Record._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('Subjects2')
          : FirebaseFirestore.instance.collectionGroup('Subjects2');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('Subjects2').doc(id);

  static Stream<Subjects2Record> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => Subjects2Record.fromSnapshot(s));

  static Future<Subjects2Record> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => Subjects2Record.fromSnapshot(s));

  static Subjects2Record fromSnapshot(DocumentSnapshot snapshot) =>
      Subjects2Record._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static Subjects2Record getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      Subjects2Record._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'Subjects2Record(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is Subjects2Record &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSubjects2RecordData({
  String? name,
  DateTime? createdAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'createdAt': createdAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class Subjects2RecordDocumentEquality implements Equality<Subjects2Record> {
  const Subjects2RecordDocumentEquality();

  @override
  bool equals(Subjects2Record? e1, Subjects2Record? e2) {
    return e1?.name == e2?.name && e1?.createdAt == e2?.createdAt;
  }

  @override
  int hash(Subjects2Record? e) =>
      const ListEquality().hash([e?.name, e?.createdAt]);

  @override
  bool isValidKey(Object? o) => o is Subjects2Record;
}
