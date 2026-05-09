


import 'package:flutter/material.dart';


extension StringX on String {
  
  String get toTitleCase {
    if (isEmpty) return this;
    return split(' ')
        .map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1).toLowerCase()}')
        .join(' ');
  }

  
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }


  String truncate(int maxLength, {String ellipsis = '...'}) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}$ellipsis';
  }

  
  bool get isValidUrl {
    final uri = Uri.tryParse(this);
    return uri != null && (uri.scheme == 'http' || uri.scheme == 'https');
  }

  
  bool get isNotBlank => trim().isNotEmpty;

  
  bool get isBlank => trim().isEmpty;

  
  String orDefault(String fallback) => isBlank ? fallback : this;

  
  String limit(int count) => length > count ? substring(0, count) : this;

  
  String get cleanedInstructions {
    return replaceAll('\r\n', '\n')
        .replaceAll('\r', '\n')
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .join('\n\n');
  }
}


extension NullableStringX on String? {
  
  String orDefault(String fallback) {
    final value = this;
    if (value == null || value.trim().isEmpty) return fallback;
    return value;
  }

  
  bool get isNullOrBlank {
    final value = this;
    return value == null || value.trim().isEmpty;
  }

  
  bool get isValidUrl {
    final value = this;
    if (value == null || value.trim().isEmpty) return false;
    return value.isValidUrl;
  }
}


extension NumX on num {
  
  EdgeInsets get horizontal => EdgeInsets.symmetric(horizontal: toDouble());

  
  EdgeInsets get vertical => EdgeInsets.symmetric(vertical: toDouble());

  
  EdgeInsets get all => EdgeInsets.all(toDouble());

  
  Widget get heightBox => SizedBox(height: toDouble());

  
  Widget get widthBox => SizedBox(width: toDouble());
}


extension WidgetX on Widget {
  
  Widget padAll(double value) => Padding(
    padding: EdgeInsets.all(value),
    child: this,
  );

  
  Widget padSymmetric({double horizontal = 0, double vertical = 0}) => Padding(
    padding: EdgeInsets.symmetric(horizontal: horizontal, vertical: vertical),
    child: this,
  );

  
  Widget padOnly({
    double left = 0, double right = 0,
    double top = 0, double bottom = 0,
  }) => Padding(
    padding: EdgeInsets.only(left: left, right: right, top: top, bottom: bottom),
    child: this,
  );

  
  Widget get expanded => Expanded(child: this);

  
  Widget get centered => Center(child: this);

  
  Widget withOpacity(double opacity) => Opacity(opacity: opacity, child: this);

  
  Widget clipRounded(double radius) => ClipRRect(
    borderRadius: BorderRadius.circular(radius),
    child: this,
  );
}


extension ListX<T> on List<T> {

  T? safeGet(int index) => index >= 0 && index < length ? this[index] : null;


  Iterable<List<T>> chunks(int size) sync* {
    for (var i = 0; i < length; i += size) {
      yield sublist(i, (i + size).clamp(0, length));
    }
  }

  
  List<T>? get nullIfEmpty => isEmpty ? null : this;
}


extension ContextX on BuildContext {
  
  ThemeData get theme => Theme.of(this);

  
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  
  TextTheme get textTheme => Theme.of(this).textTheme;

  
  void showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError
            ? colorScheme.errorContainer
            : colorScheme.surfaceContainerHighest,
      ),
    );
  }
}