import 'package:flutter_test/flutter_test.dart';

import 'package:myapp/main.dart';

void main() {
  testWidgets('首页展示 Banner 与推荐列表', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('推荐'), findsOneWidget);
    expect(find.text('2026 科技趋势前瞻'), findsOneWidget);
    expect(
      find.textContaining('国产大飞机'),
      findsOneWidget,
    );
  });
}
