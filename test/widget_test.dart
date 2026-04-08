import 'package:flutter_test/flutter_test.dart';

import 'package:special_chart_scene_demo/main.dart';

void main() {
  testWidgets('app shows the special chart tabs', (tester) async {
    await tester.pumpWidget(const SpecialChartSceneApp());

    expect(find.text('特定场景图表实验室'), findsOneWidget);
    expect(find.text('导览'), findsOneWidget);
    expect(find.text('气泡图'), findsOneWidget);
    expect(find.text('Web 大数据'), findsOneWidget);
  });
}
