// lib/core/extensions/app_extensions.dart
//
// ═══════════════════════════════════════════════════════════════════════════
//  LUMIÈRE — DART EXTENSION METHODS
//
//  Extension methods let us add new functionality to existing Dart types
//  without subclassing. This dramatically reduces boilerplate.
//
//  INCLUDED:
//    StringX       — capitalize, truncate, toTitleCase, isValidUrl
//    NumX          — px helpers (spacing calculations)
//    WidgetX       — padding, shimmer, animate helpers
//    ListX         — safeGet, chunks
//    DateTimeX     — friendly formatting (for publishedAt fields)
//
//  USAGE EXAMPLES:
//    'hello world'.toTitleCase()        → 'Hello World'
//    'This is a long...'.truncate(30)   → 'This is a long...'
//    16.0.horizontal                    → EdgeInsets.symmetric(horizontal: 16)
//    myWidget.padAll(16)                → Padding(padding: EdgeInsets.all(16))
// ═══════════════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

// ─── STRING EXTENSIONS ────────────────────────────────────────────────────────
extension StringX on String {
  /// 'hello world' → 'Hello World'
  String get toTitleCase {
    if (isEmpty) return this;
    return split(' ')
        .map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1).toLowerCase()}')
        .join(' ');
  }

  /// 'hello world' → 'Hello world'
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  /// Truncates to [maxLength] and appends '...' if longer.
  /// 'This is long text'.truncate(12) → 'This is long...'
  String truncate(int maxLength, {String ellipsis = '...'}) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}$ellipsis';
  }

  /// Returns true if this string is a valid HTTP/HTTPS URL.
  bool get isValidUrl {
    final uri = Uri.tryParse(this);
    return uri != null && (uri.scheme == 'http' || uri.scheme == 'https');
  }

  /// Returns true if the string is not empty and not only whitespace.
  bool get isNotBlank => trim().isNotEmpty;

  /// Returns true if the string is empty or only whitespace.
  bool get isBlank => trim().isEmpty;

  /// Returns this or [fallback] if this is blank.
  String orDefault(String fallback) => isBlank ? fallback : this;

  /// Returns the string limited to [count] characters, or the full string.
  String limit(int count) => length > count ? substring(0, count) : this;

  /// Cleans instruction text: removes extra whitespace and carriage returns.
  String get cleanedInstructions {
    return replaceAll('\r\n', '\n')
        .replaceAll('\r', '\n')
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .join('\n\n');
  }
}

// ─── NULLABLE STRING EXTENSIONS ───────────────────────────────────────────────
extension NullableStringX on String? {
  /// Returns this value or [fallback] if null or blank.
  String orDefault(String fallback) {
    final value = this;
    if (value == null || value.trim().isEmpty) return fallback;
    return value;
  }

  /// Returns true if the value is null or blank.
  bool get isNullOrBlank {
    final value = this;
    return value == null || value.trim().isEmpty;
  }

  /// Returns true if the value is a non-empty valid URL.
  bool get isValidUrl {
    final value = this;
    if (value == null || value.trim().isEmpty) return false;
    return value.isValidUrl;
  }
}

// ─── NUM EXTENSIONS ───────────────────────────────────────────────────────────
extension NumX on num {
  /// Horizontal EdgeInsets: EdgeInsets.symmetric(horizontal: value)
  EdgeInsets get horizontal => EdgeInsets.symmetric(horizontal: toDouble());

  /// Vertical EdgeInsets: EdgeInsets.symmetric(vertical: value)
  EdgeInsets get vertical => EdgeInsets.symmetric(vertical: toDouble());

  /// All-sides EdgeInsets: EdgeInsets.all(value)
  EdgeInsets get all => EdgeInsets.all(toDouble());

  /// SizedBox with this as its height
  Widget get heightBox => SizedBox(height: toDouble());

  /// SizedBox with this as its width
  Widget get widthBox => SizedBox(width: toDouble());
}

// ─── WIDGET EXTENSIONS ────────────────────────────────────────────────────────
extension WidgetX on Widget {
  /// Wraps widget in Padding(EdgeInsets.all(value))
  Widget padAll(double value) => Padding(
    padding: EdgeInsets.all(value),
    child: this,
  );

  /// Wraps widget in Padding(EdgeInsets.symmetric(horizontal: h, vertical: v))
  Widget padSymmetric({double horizontal = 0, double vertical = 0}) => Padding(
    padding: EdgeInsets.symmetric(horizontal: horizontal, vertical: vertical),
    child: this,
  );

  /// Wraps widget in Padding with individual sides
  Widget padOnly({
    double left = 0, double right = 0,
    double top = 0, double bottom = 0,
  }) => Padding(
    padding: EdgeInsets.only(left: left, right: right, top: top, bottom: bottom),
    child: this,
  );

  /// Wraps widget in an Expanded
  Widget get expanded => Expanded(child: this);

  /// Wraps widget in a Center
  Widget get centered => Center(child: this);

  /// Wraps widget in Opacity
  Widget withOpacity(double opacity) => Opacity(opacity: opacity, child: this);

  /// Wraps widget in ClipRRect with given radius
  Widget clipRounded(double radius) => ClipRRect(
    borderRadius: BorderRadius.circular(radius),
    child: this,
  );
}

// ─── LIST EXTENSIONS ──────────────────────────────────────────────────────────
extension ListX<T> on List<T> {
  /// Safe index access — returns null if index is out of bounds.
  /// Prevents RangeError from API data with unexpected lengths.
  T? safeGet(int index) => index >= 0 && index < length ? this[index] : null;

  /// Splits the list into chunks of [size].
  /// Useful for rendering ingredients in rows.
  /// [1,2,3,4,5].chunks(2) → [[1,2],[3,4],[5]]
  Iterable<List<T>> chunks(int size) sync* {
    for (var i = 0; i < length; i += size) {
      yield sublist(i, (i + size).clamp(0, length));
    }
  }

  /// Returns null if empty, otherwise returns the list.
  List<T>? get nullIfEmpty => isEmpty ? null : this;
}

// ─── CONTEXT EXTENSIONS ───────────────────────────────────────────────────────
extension ContextX on BuildContext {
  /// The current theme
  ThemeData get theme => Theme.of(this);

  /// The current color scheme
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  /// The current text theme
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Show a snack bar — shorthand for ScaffoldMessenger.of(context).showSnackBar(...)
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