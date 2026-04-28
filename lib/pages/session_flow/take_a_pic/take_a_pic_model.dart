import '/backend/firebase_storage/storage.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/index.dart';
import 'take_a_pic_widget.dart' show TakeAPicWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TakeAPicModel extends FlutterFlowModel<TakeAPicWidget> {
  ///  Local state fields for this page.

  bool? photoerror;

  bool? photo2error;

  ///  State fields for stateful widgets in this page.

  bool isDataUploading_seshpic = false;
  FFUploadedFile uploadedLocalFile_seshpic =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_seshpic = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
