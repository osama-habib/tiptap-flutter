import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tiptap_flutter/src/editor/selection/selection_overlay_controls.dart';

/// The selection handles point the way the text runs at each endpoint: in
/// RTL (Arabic) text the start handle is the right type and the end handle
/// the left type, as in Flutter's own text fields.
void main() {
  Future<List<double>> handleLefts(
    WidgetTester t,
    TextDirection start,
    TextDirection end,
  ) async {
    await t.pumpWidget(
      MaterialApp(
        theme: ThemeData(platform: TargetPlatform.android),
        home: Stack(
          children: [
            EditorSelectionHandles(
              geometry: SelectionChromeGeometry(
                startTop: const Offset(200, 100),
                startCaretHeight: 20,
                endTop: const Offset(100, 100),
                endCaretHeight: 20,
                startDirection: start,
                endDirection: end,
              ),
              onDragStart: (_, __) {},
              onDragUpdate: (_, __) {},
              onDragEnd: (_) {},
            ),
          ],
        ),
      ),
    );
    final positioned = t
        .widgetList<Positioned>(find.descendant(
          of: find.byType(EditorSelectionHandles),
          matching: find.byType(Positioned),
        ))
        .where((p) => p.left != null && p.right == null)
        .toList();
    return [positioned[0].left!, positioned[1].left!];
  }

  // Material handles: the right type anchors at its own left edge, the left
  // type at its right edge, so its box starts one handle width before.
  testWidgets('[UT] RTL: start handle is the right type, end the left type',
      (t) async {
    final lefts = await handleLefts(t, TextDirection.rtl, TextDirection.rtl);
    expect(lefts[0], 200, reason: 'start: right type, box starts at the x');
    expect(lefts[1], lessThan(100), reason: 'end: left type, box before x');
  });

  testWidgets('[UT] LTR: start handle is the left type, end the right type',
      (t) async {
    final lefts = await handleLefts(t, TextDirection.ltr, TextDirection.ltr);
    expect(lefts[0], lessThan(200), reason: 'start: left type, box before x');
    expect(lefts[1], 100, reason: 'end: right type, box starts at the x');
  });
}
