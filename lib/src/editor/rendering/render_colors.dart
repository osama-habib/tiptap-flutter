import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter/painting.dart';

/// Colours the document renderer paints outside the body text: links, code,
/// quotes, rules, tables and image placeholders.
///
/// Every value defaults to the renderer's original fixed colour, so a host
/// that passes nothing renders exactly as before. A host with a dark theme
/// passes its own (see [TiptapEditor.renderColors]).
@immutable
class TiptapRenderColors {
  const TiptapRenderColors({
    this.link = const Color(0xFF1A73E8),
    this.inlineCodeBackground = const Color(0x1A000000),
    this.blockquoteBar = const Color(0xFFBDBDBD),
    this.codeBlockBackground = const Color(0xFFF5F5F5),
    this.codeBlockText = const Color(0xFF37474F),
    this.codeBlockLanguage = const Color(0xFF9E9E9E),
    this.horizontalRule = const Color(0xFFE0E0E0),
    this.tableBorder = const Color(0xFFD4D4D8),
    this.tableHeaderBackground = const Color(0xFFF4F4F5),
    this.imagePlaceholderBackground = const Color(0xFFF5F5F5),
    this.imagePlaceholderText = const Color(0xFF9E9E9E),
    this.imageCaption = const Color(0xFF757575),
  });

  /// Link text and its underline.
  final Color link;

  /// Behind inline `code` marks.
  final Color inlineCodeBackground;

  /// The bar at the start of a blockquote.
  final Color blockquoteBar;

  final Color codeBlockBackground;
  final Color codeBlockText;

  /// The language label above a code block.
  final Color codeBlockLanguage;

  final Color horizontalRule;
  final Color tableBorder;
  final Color tableHeaderBackground;

  /// The box shown for an image with no source or one that failed to load.
  final Color imagePlaceholderBackground;
  final Color imagePlaceholderText;

  /// An image's title under it.
  final Color imageCaption;

  @override
  bool operator ==(Object other) =>
      other is TiptapRenderColors &&
      other.link == link &&
      other.inlineCodeBackground == inlineCodeBackground &&
      other.blockquoteBar == blockquoteBar &&
      other.codeBlockBackground == codeBlockBackground &&
      other.codeBlockText == codeBlockText &&
      other.codeBlockLanguage == codeBlockLanguage &&
      other.horizontalRule == horizontalRule &&
      other.tableBorder == tableBorder &&
      other.tableHeaderBackground == tableHeaderBackground &&
      other.imagePlaceholderBackground == imagePlaceholderBackground &&
      other.imagePlaceholderText == imagePlaceholderText &&
      other.imageCaption == imageCaption;

  @override
  int get hashCode => Object.hash(
        link,
        inlineCodeBackground,
        blockquoteBar,
        codeBlockBackground,
        codeBlockText,
        codeBlockLanguage,
        horizontalRule,
        tableBorder,
        tableHeaderBackground,
        imagePlaceholderBackground,
        imagePlaceholderText,
        imageCaption,
      );
}

/// The colours for the current render, set by the document renderer at the
/// top of its build and read by the builders during that same synchronous
/// node walk (the same mechanism as the base text style). Not public API.
TiptapRenderColors currentRenderColors = const TiptapRenderColors();
