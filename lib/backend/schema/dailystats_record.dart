import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DailystatsRecord extends FirestoreRecord {
  DailystatsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  bool hasDate() => _date != null;

  // "sessionscount" field.
  int? _sessionscount;
  int get sessionscount => _sessionscount ?? 0;
  bool hasSessionscount() => _sessionscount != null;

  // "minuteworked" field.
  double? _minuteworked;
  double get minuteworked => _minuteworked ?? 0.0;
  bool hasMinuteworked() => _minuteworked != null;

  // "weekKey" field.
  String? _weekKey;
  String get weekKey => _weekKey ?? '';
  bool hasWeekKey() => _weekKey != null;

  // "monthKey" field.
  String? _monthKey;
  String get monthKey => _monthKey ?? '';
  bool hasMonthKey() => _monthKey != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _date = snapshotData['date'] as DateTime?;
    _sessionscount = castToType<int>(snapshotData['sessionscount']);
    _minuteworked = castToType<double>(snapshotData['minuteworked']);
    _weekKey = snapshotData['weekKey'] as String?;
    _monthKey = snapshotData['monthKey'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('dailystats')
          : FirebaseFirestore.instance.collectionGroup('dailystats');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('dailystats').doc(id);

  static Stream<DailystatsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DailystatsRecord.fromSnapshot(s));

  static Future<DailystatsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DailystatsRecord.fromSnapshot(s));

  static DailystatsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DailystatsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DailystatsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DailystatsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DailystatsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DailystatsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createDailystatsRecordData({
  DateTime? date,
  int? sessionscount,
  double? minuteworked,
  String? weekKey,
  String? monthKey,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'date': date,
      'sessionscount': sessionscount,
      'minuteworked': minuteworked,
      'weekKey': weekKey,
      'monthKey': monthKey,
    }.withoutNulls,
  );

  return firestoreData;
}

class DailystatsRecordDocumentEquality implements Equality<DailystatsRecord> {
  const DailystatsRecordDocumentEquality();

  @override
  bool equals(DailystatsRecord? e1, DailystatsRecord? e2) {
    return e1?.date == e2?.date &&
        e1?.sessionscount == e2?.sessionscount &&
        e1?.minuteworked == e2?.minuteworked &&
        e1?.weekKey == e2?.weekKey &&
        e1?.monthKey == e2?.monthKey;
  }

  @override
  int hash(DailystatsRecord? e) => const ListEquality().hash(
      [e?.date, e?.sessionscount, e?.minuteworked, e?.weekKey, e?.monthKey]);

  @override
  bool isValidKey(Object? o) => o is DailystatsRecord;
}
