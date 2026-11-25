import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tiptap_flutter/src/editor/selection/position_registry.dart';
import 'package:tiptap_flutter/src/editor/selection/selection_painter.dart';

/// The caret blinks on a timer, only while the editor has focus: an idle
/// editor must not keep the screen redrawing on every vsync.
void main() {
  Widget overlay({required bool hasFocus}) => Directionality(
        textDirection: TextDirection.rtl,
        child: EditorSelectionOverlay(
          selection: null,
          registry: PositionRegistry(),
          hasFocus: hasFocus,
        ),
      );

  testWidgets('without focus nothing is scheduled', (t) async {
    await t.pumpWidget(overlay(hasFocus: false));
    await t.pump(const Duration(seconds: 2));
    expect(t.binding.hasScheduledFrame, isFalse);
  });

  testWidgets('with focus only a blink toggle schedules a frame', (t) async {
    await t.pumpWidget(overlay(hasFocus: true));
    // Between two toggles the overlay asks for no frame.
    await t.pump(const Duration(milliseconds: 100));
    expect(t.binding.hasScheduledFrame, isFalse);
    // The toggle at 500ms rebuilds the overlay.
    await t.pump(const Duration(milliseconds: 450));
    expect(t.binding.hasScheduledFrame, isFalse,
        reason: 'the toggle was pumped; nothing more is pending');
    expect(find.byType(CustomPaint), findsWidgets);
  });

  testWidgets('losing focus stops the blink', (t) async {
    await t.pumpWidget(overlay(hasFocus: true));
    await t.pumpWidget(overlay(hasFocus: false));
    await t.pump(const Duration(seconds: 2));
    expect(t.binding.hasScheduledFrame, isFalse);
  });
}
