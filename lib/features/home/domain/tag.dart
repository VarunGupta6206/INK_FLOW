import 'package:flutter/foundation.dart';

/// A persisted user tag used to filter and color-code notes.
@immutable
class Tag {
  const Tag({required this.id, required this.label, required this.color});

  final String id;
  final String label;
  final int color;
}
