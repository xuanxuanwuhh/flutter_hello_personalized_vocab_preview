import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_hello_personalized/main.dart';

void main() {
  testWidgets('vocabulary cards reveal meaning and track progress', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const VocabularyStudioApp());

    expect(find.text('吴宣萱的单词记忆卡片'), findsOneWidget);
    expect(find.text('已掌握：0/8'), findsOneWidget);
    expect(find.text('innovation'), findsAtLeastNWidgets(1));

    final revealButton = find.widgetWithText(FilledButton, '查看释义');
    await tester.ensureVisible(revealButton);
    await tester.pumpAndSettle();
    await tester.tap(revealButton);
    await tester.pumpAndSettle();

    expect(find.text('创新；新方法'), findsOneWidget);

    final masteredButton = find.widgetWithText(OutlinedButton, '标记掌握');
    await tester.ensureVisible(masteredButton);
    await tester.pumpAndSettle();
    await tester.tap(masteredButton);
    await tester.pump();

    expect(find.text('已掌握：1/8'), findsOneWidget);

    final nextButton = find.byIcon(Icons.arrow_forward).last;
    await tester.ensureVisible(nextButton);
    await tester.pumpAndSettle();
    await tester.tap(nextButton);
    await tester.pumpAndSettle();

    expect(find.text('experiment'), findsAtLeastNWidgets(1));
  });
}
