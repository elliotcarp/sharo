import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class Sessions2Record extends FirestoreRecord {
  Sessions2Record._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "subject" field.
  String? _subject;
  String get subject => _subject ?? '';
  bool hasSubject() => _subject != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "startedAt" field.
  DateTime? _startedAt;
  DateTime? get startedAt => _startedAt;
  bool hasStartedAt() => _startedAt != null;

  // "endedAt" field.
  DateTime? _endedAt;
  DateTime? get endedAt => _endedAt;
  bool hasEndedAt() => _endedAt != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "imageURL" field.
  String? _imageURL;
  String get imageURL => _imageURL ?? '';
  bool hasImageURL() => _imageURL != null;

  // "likeCount" field.
  int? _likeCount;
  int get likeCount => _likeCount ?? 0;
  bool hasLikeCount() => _likeCount != null;

  // "commentCount" field.
  int? _commentCount;
  int get commentCount => _commentCount ?? 0;
  bool hasCommentCount() => _commentCount != null;

  // "userId" field.
  String? _userId;
  String get userId => _userId ?? '';
  bool hasUserId() => _userId != null;

  // "SessionPFP" field.
  String? _sessionPFP;
  String get sessionPFP => _sessionPFP ?? '';
  bool hasSessionPFP() => _sessionPFP != null;

  // "SessionDisplayName" field.
  String? _sessionDisplayName;
  String get sessionDisplayName => _sessionDisplayName ?? '';
  bool hasSessionDisplayName() => _sessionDisplayName != null;

  // "durationMinute" field.
  int? _durationMinute;
  int get durationMinute => _durationMinute ?? 0;
  bool hasDurationMinute() => _durationMinute != null;

  // "likedBy" field.
  List<DocumentReference>? _likedBy;
  List<DocumentReference> get likedBy => _likedBy ?? const [];
  bool hasLikedBy() => _likedBy != null;

  // "image2URL" field.
  String? _image2URL;
  String get image2URL => _image2URL ?? '';
  bool hasImage2URL() => _image2URL != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _subject = snapshotData['subject'] as String?;
    _description = snapshotData['description'] as String?;
    _startedAt = snapshotData['startedAt'] as DateTime?;
    _endedAt = snapshotData['endedAt'] as DateTime?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _imageURL = snapshotData['imageURL'] as String?;
    _likeCount = castToType<int>(snapshotData['likeCount']);
    _commentCount = castToType<int>(snapshotData['commentCount']);
    _userId = snapshotData['userId'] as String?;
    _sessionPFP = snapshotData['SessionPFP'] as String?;
    _sessionDisplayName = snapshotData['SessionDisplayName'] as String?;
    _durationMinute = castToType<int>(snapshotData['durationMinute']);
    _likedBy = getDataList(snapshotData['likedBy']);
    _image2URL = snapshotData['image2URL'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('sessions2')
          : FirebaseFirestore.instance.collectionGroup('sessions2');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('sessions2').doc(id);

  static Stream<Sessions2Record> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => Sessions2Record.fromSnapshot(s));

  static Future<Sessions2Record> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => Sessions2Record.fromSnapshot(s));

  static Sessions2Record fromSnapshot(DocumentSnapshot snapshot) =>
      Sessions2Record._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static Sessions2Record getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      Sessions2Record._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'Sessions2Record(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is Sessions2Record &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSessions2RecordData({
  String? subject,
  String? description,
  DateTime? startedAt,
  DateTime? endedAt,
  DateTime? createdAt,
  String? imageURL,
  int? likeCount,
  int? commentCount,
  String? userId,
  String? sessionPFP,
  String? sessionDisplayName,
  int? durationMinute,
  String? image2URL,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'subject': subject,
      'description': description,
      'startedAt': startedAt,
      'endedAt': endedAt,
      'createdAt': createdAt,
      'imageURL': imageURL,
      'likeCount': likeCount,
      'commentCount': commentCount,
      'userId': userId,
      'SessionPFP': sessionPFP,
      'SessionDisplayName': sessionDisplayName,
      'durationMinute': durationMinute,
      'image2URL': image2URL,
    }.withoutNulls,
  );

  return firestoreData;
}

class Sessions2RecordDocumentEquality implements Equality<Sessions2Record> {
  const Sessions2RecordDocumentEquality();

  @override
  bool equals(Sessions2Record? e1, Sessions2Record? e2) {
    const listEquality = ListEquality();
    return e1?.subject == e2?.subject &&
        e1?.description == e2?.description &&
        e1?.startedAt == e2?.startedAt &&
        e1?.endedAt == e2?.endedAt &&
        e1?.createdAt == e2?.createdAt &&
        e1?.imageURL == e2?.imageURL &&
        e1?.likeCount == e2?.likeCount &&
        e1?.commentCount == e2?.commentCount &&
        e1?.userId == e2?.userId &&
        e1?.sessionPFP == e2?.sessionPFP &&
        e1?.sessionDisplayName == e2?.sessionDisplayName &&
        e1?.durationMinute == e2?.durationMinute &&
        listEquality.equals(e1?.likedBy, e2?.likedBy) &&
        e1?.image2URL == e2?.image2URL;
  }

  @override
  int hash(Sessions2Record? e) => const ListEquality().hash([
        e?.subject,
        e?.description,
        e?.startedAt,
        e?.endedAt,
        e?.createdAt,
        e?.imageURL,
        e?.likeCount,
        e?.commentCount,
        e?.userId,
        e?.sessionPFP,
        e?.sessionDisplayName,
        e?.durationMinute,
        e?.likedBy,
        e?.image2URL
      ]);

  @override
  bool isValidKey(Object? o) => o is Sessions2Record;
}
