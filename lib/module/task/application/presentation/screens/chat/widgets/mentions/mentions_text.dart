import 'package:flutter/material.dart';

/// A widget that displays text with colored mentions based on provided indices
class ColoredMentionsText extends StatelessWidget {
  final String message;
  final List<List<int>> mentionIndices;
  final Color mentionColor;
  final TextStyle? textStyle;
  final TextAlign textAlign;
  final TextOverflow overflow;
  final int? maxLines;

  const ColoredMentionsText({
    Key? key,
    required this.message,
    required this.mentionIndices,
    this.mentionColor = Colors.blue,
    this.textStyle,
    this.textAlign = TextAlign.start,
    this.overflow = TextOverflow.clip,
    this.maxLines,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // If no indices or empty message, just return regular text
    if (mentionIndices.isEmpty || message.isEmpty) {
      return Text(
        message,
        style: textStyle,
        textAlign: textAlign,
        overflow: overflow,
        maxLines: maxLines,
      );
    }

    // Sort indices to ensure we process them in order
    final sortedIndices = List<List<int>>.from(mentionIndices)
      ..sort((a, b) => a[0].compareTo(b[0]));

    // Create text spans
    final List<TextSpan> spans = [];
    int currentPosition = 0;

    for (final indices in sortedIndices) {
      // Validate indices to prevent out-of-range errors
      if (indices.length != 2 ||
          indices[0] < 0 ||
          indices[1] > message.length ||
          indices[0] >= indices[1]) {
        continue;
      }

      final startIndex = indices[0];
      final endIndex = indices[1];

      // Add text before the mention if there is any
      if (currentPosition < startIndex) {
        spans.add(TextSpan(
          text: message.substring(currentPosition, startIndex),
          style: textStyle,
        ));
      }

      // Add the mention with colored style
      spans.add(TextSpan(
        text: message.substring(startIndex, endIndex),
        style: textStyle?.copyWith(
              color: mentionColor,
              fontWeight: FontWeight.w400,
            ) ??
            TextStyle(
              color: mentionColor,
              fontWeight: FontWeight.w400,
            ),
      ));

      currentPosition = endIndex;
    }

    // Add any remaining text after the last mention
    if (currentPosition < message.length) {
      spans.add(TextSpan(
        text: message.substring(currentPosition),
        style: textStyle,
      ));
    }

    // Return rich text with all spans
    return RichText(
      text: TextSpan(
        style: textStyle ?? DefaultTextStyle.of(context).style,
        children: spans,
      ),
      textAlign: textAlign,
      overflow: overflow,
      maxLines: maxLines,
    );
  }
}
