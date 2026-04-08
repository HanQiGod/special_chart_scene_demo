import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bubble_chart/flutter_bubble_chart.dart';

import 'src/web_chart_scene_tab_stub.dart'
    if (dart.library.js_interop) 'src/web_chart_scene_tab_web.dart';

void main() {
  runApp(const SpecialChartSceneApp());
}

class SpecialChartSceneApp extends StatelessWidget {
  const SpecialChartSceneApp({super.key});

  @override
  Widget build(BuildContext context) {
    final baseTheme = ThemeData(useMaterial3: true);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '特定场景图表实验室',
      theme: baseTheme.copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFC75B39),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F0E6),
        cardTheme: const CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(28)),
          ),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF5F0E6),
          foregroundColor: Color(0xFF172126),
          centerTitle: false,
          scrolledUnderElevation: 0,
        ),
        textTheme: baseTheme.textTheme.apply(
          bodyColor: const Color(0xFF172126),
          displayColor: const Color(0xFF172126),
        ),
      ),
      home: const _HomePage(),
    );
  }
}

class _HomePage extends StatelessWidget {
  const _HomePage();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 86,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                '特定场景图表实验室',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
              ),
              SizedBox(height: 4),
              Text(
                '把文章里的“趣味气泡图 + Web 大数据图”做成可运行 demo',
                style: TextStyle(fontSize: 13, color: Color(0xFF5C666B)),
              ),
            ],
          ),
          bottom: const TabBar(
            dividerColor: Colors.transparent,
            indicatorSize: TabBarIndicatorSize.tab,
            tabs: [
              Tab(text: '导览'),
              Tab(text: '气泡图'),
              Tab(text: 'Web 大数据'),
            ],
          ),
        ),
        body: const SafeArea(
          child: TabBarView(
            children: [_OverviewTab(), _BubbleChartTab(), WebChartSceneTab()],
          ),
        ),
      ),
    );
  }
}

class _OverviewTab extends StatelessWidget {
  const _OverviewTab();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(32),
              gradient: const LinearGradient(
                colors: [Color(0xFFF8E6CA), Color(0xFFE7F0E7)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color.fromRGBO(101, 77, 46, 0.09),
                  blurRadius: 28,
                  offset: Offset(0, 16),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  '精准解决特定场景',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900),
                ),
                SizedBox(height: 12),
                Text(
                  '这个项目不去堆所有图表类型，而是专门复现文章里提到的两个高价值场景：'
                  '用物理动画做吸睛的气泡图，以及在 Web 端展示大量时间序列数据。',
                  style: TextStyle(
                    height: 1.6,
                    fontSize: 15,
                    color: Color(0xFF334046),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const _OverviewCard(
            icon: Icons.bubble_chart_rounded,
            title: 'flutter_bubble_chart',
            subtitle: '带物理动画的气泡图，适合做币圈热度、资产板块、技能分布等吸睛型展示。',
            bullets: [
              '气泡会持续运动、碰撞、回弹，天然比静态圆点更有层次感',
              '支持正负值颜色映射，适合涨跌、增减、盈亏等语义',
              '点击空白区域会产生排斥力，适合做演示和交互引导',
            ],
            toneColor: Color(0xFF1D6A8A),
          ),
          const SizedBox(height: 16),
          const _OverviewCard(
            icon: Icons.monitor_heart_outlined,
            title: 'flutter_data_graph',
            subtitle: '偏 Web 场景的大数据时间序列图表，底层走 Dygraph.js，擅长处理长时间跨度曲线。',
            bullets: [
              '缩放、平移、悬浮高亮等交互开箱可用',
              '适合传感器监控、行情走势、运行指标看板',
              '本项目在非 Web 端会自动显示运行提示，避免直接崩溃',
            ],
            toneColor: Color(0xFF8A4A27),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: const Color(0xFFE4DCCF)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  '运行建议',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                ),
                SizedBox(height: 12),
                _RunHint(title: '想看完整双场景效果', command: 'flutter run -d chrome'),
                SizedBox(height: 10),
                _RunHint(title: '只想体验气泡图', command: 'flutter run'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BubbleChartTab extends StatefulWidget {
  const _BubbleChartTab();

  @override
  State<_BubbleChartTab> createState() => _BubbleChartTabState();
}

class _BubbleChartTabState extends State<_BubbleChartTab> {
  final Random _random = Random();
  BubbleSceneType _sceneType = BubbleSceneType.crypto;
  late List<String> _names;
  late List<double> _values;

  BubbleSceneDefinition get _activeScene => _bubbleScenes[_sceneType]!;

  @override
  void initState() {
    super.initState();
    _names = _activeScene.items
        .map((item) => item.name)
        .toList(growable: false);
    _values = _activeScene.items
        .map((item) => item.baseValue)
        .toList(growable: false);
  }

  void _switchScene(BubbleSceneType sceneType) {
    final nextScene = _bubbleScenes[sceneType]!;

    setState(() {
      _sceneType = sceneType;
      _names = nextScene.items.map((item) => item.name).toList(growable: false);
      _values = nextScene.items
          .map((item) => _jitter(item.baseValue, nextScene.refreshSpread))
          .toList(growable: false);
    });
  }

  void _refreshValues() {
    final scene = _activeScene;

    setState(() {
      _values = scene.items
          .map((item) => _jitter(item.baseValue, scene.refreshSpread))
          .toList(growable: false);
    });
  }

  double _jitter(double base, double spread) {
    final delta = (_random.nextDouble() * 2 - 1) * spread;
    return double.parse((base + delta).toStringAsFixed(1));
  }

  int _indexOfMaxValue() {
    var targetIndex = 0;
    for (var i = 1; i < _values.length; i++) {
      if (_values[i] > _values[targetIndex]) {
        targetIndex = i;
      }
    }
    return targetIndex;
  }

  int _indexOfMinValue() {
    var targetIndex = 0;
    for (var i = 1; i < _values.length; i++) {
      if (_values[i] < _values[targetIndex]) {
        targetIndex = i;
      }
    }
    return targetIndex;
  }

  String _formatValue(double value) {
    final sign = value > 0 ? '+' : '';
    return '$sign${value.toStringAsFixed(1)}${_activeScene.unitSuffix}';
  }

  @override
  Widget build(BuildContext context) {
    final positiveCount = _values.where((value) => value > 0).length;
    final negativeCount = _values.length - positiveCount;
    final strongestGainIndex = _indexOfMaxValue();
    final sharpestDropIndex = _indexOfMinValue();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(26),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: const Color(0xFFE5DBCC)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _activeScene.title,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  _activeScene.subtitle,
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.6,
                    color: Color(0xFF5D676C),
                  ),
                ),
                const SizedBox(height: 18),
                SegmentedButton<BubbleSceneType>(
                  segments: const [
                    ButtonSegment<BubbleSceneType>(
                      value: BubbleSceneType.crypto,
                      label: Text('币圈热度'),
                      icon: Icon(Icons.currency_bitcoin),
                    ),
                    ButtonSegment<BubbleSceneType>(
                      value: BubbleSceneType.skill,
                      label: Text('技能分布'),
                      icon: Icon(Icons.hub_outlined),
                    ),
                  ],
                  selected: {_sceneType},
                  onSelectionChanged: (selected) =>
                      _switchScene(selected.first),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _StatCard(
                      label: '最强上涨',
                      value:
                          '${_names[strongestGainIndex]}  ${_formatValue(_values[strongestGainIndex])}',
                      accentColor: const Color(0xFF3B9656),
                    ),
                    _StatCard(
                      label: '最大回撤',
                      value:
                          '${_names[sharpestDropIndex]}  ${_formatValue(_values[sharpestDropIndex])}',
                      accentColor: const Color(0xFFD95C4A),
                    ),
                    _StatCard(
                      label: '气泡数量',
                      value: '${_values.length} 个节点',
                      accentColor: const Color(0xFF246B87),
                    ),
                    _StatCard(
                      label: '正负分布',
                      value: '$positiveCount 正 / $negativeCount 负',
                      accentColor: const Color(0xFF8A5A28),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              gradient: const LinearGradient(
                colors: [Color(0xFF0D1B28), Color(0xFF223444)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color.fromRGBO(17, 29, 36, 0.24),
                  blurRadius: 32,
                  offset: Offset(0, 18),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        '点击气泡看数据，点击空白区域会把气泡推开',
                        style: TextStyle(
                          color: Color(0xFFC2CED8),
                          fontSize: 13,
                        ),
                      ),
                    ),
                    FilledButton.tonalIcon(
                      onPressed: _refreshValues,
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('刷新样本'),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                SizedBox(
                  height: max(360, MediaQuery.sizeOf(context).height * 0.45),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: BubbleChart(
                      names: _names,
                      values: _values,
                      onBubbleTap: (name) {
                        final index = _names.indexOf(name);
                        if (index == -1) {
                          return;
                        }

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '$name：${_formatValue(_values[index])}',
                            ),
                            duration: const Duration(milliseconds: 1200),
                          ),
                        );
                      },
                      positiveColor: const Color.fromRGBO(59, 150, 86, 0.46),
                      negativeColor: const Color.fromRGBO(217, 92, 74, 0.46),
                      minRadius: 34,
                      maxRadius: 64,
                      minOpacity: 0.26,
                      maxOpacity: 0.72,
                      showBorder: true,
                      borderWidth: 2.6,
                      damping: 0.98,
                      minVelocity: 0.3,
                      collisionDamping: 0.7,
                      randomForce: 0.05,
                      repulsionForce: 15,
                      nameTextStyle: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                      valueTextStyle: const TextStyle(
                        color: Color(0xFFEAF3F8),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Wrap(
                  spacing: 18,
                  runSpacing: 8,
                  children: [
                    _LegendChip(
                      color: Color.fromRGBO(59, 150, 86, 0.7),
                      label: '正值 / 走强',
                    ),
                    _LegendChip(
                      color: Color.fromRGBO(217, 92, 74, 0.7),
                      label: '负值 / 回落',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OverviewCard extends StatelessWidget {
  const _OverviewCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.bullets,
    required this.toneColor,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final List<String> bullets;
  final Color toneColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFE4DCCF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: toneColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: toneColor),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 15,
              height: 1.6,
              color: Color(0xFF586267),
            ),
          ),
          const SizedBox(height: 14),
          for (final bullet in bullets)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: toneColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      bullet,
                      style: const TextStyle(
                        height: 1.55,
                        color: Color(0xFF2E3A40),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _RunHint extends StatelessWidget {
  const _RunHint({required this.title, required this.command});

  final String title;
  final String command;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F5EE),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Icon(Icons.terminal_rounded, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          Text(
            command,
            style: const TextStyle(
              fontFamily: 'monospace',
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.accentColor,
  });

  final String label;
  final String value;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: accentColor.withValues(alpha: 0.16)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: accentColor,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendChip extends StatelessWidget {
  const _LegendChip({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFFE5EDF3),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

enum BubbleSceneType { crypto, skill }

class BubbleSceneDefinition {
  const BubbleSceneDefinition({
    required this.title,
    required this.subtitle,
    required this.unitSuffix,
    required this.refreshSpread,
    required this.items,
  });

  final String title;
  final String subtitle;
  final String unitSuffix;
  final double refreshSpread;
  final List<BubbleSceneItem> items;
}

class BubbleSceneItem {
  const BubbleSceneItem({required this.name, required this.baseValue});

  final String name;
  final double baseValue;
}

const Map<BubbleSceneType, BubbleSceneDefinition> _bubbleScenes = {
  BubbleSceneType.crypto: BubbleSceneDefinition(
    title: '气泡图：加密资产热度',
    subtitle: '用颜色、尺寸和碰撞动效同时表达涨跌幅和板块存在感，适合做行情总览页。',
    unitSuffix: '%',
    refreshSpread: 2.4,
    items: [
      BubbleSceneItem(name: 'BTC', baseValue: 5.2),
      BubbleSceneItem(name: 'ETH', baseValue: -3.8),
      BubbleSceneItem(name: 'BNB', baseValue: 2.1),
      BubbleSceneItem(name: 'SOL', baseValue: 8.5),
      BubbleSceneItem(name: 'XRP', baseValue: -1.2),
      BubbleSceneItem(name: 'DOGE', baseValue: -4.1),
      BubbleSceneItem(name: 'LINK', baseValue: 3.7),
      BubbleSceneItem(name: 'SUI', baseValue: 6.4),
    ],
  ),
  BubbleSceneType.skill: BubbleSceneDefinition(
    title: '气泡图：团队技能增量',
    subtitle: '把能力提升和短板直接映射成正负值，适合人才盘点、团队能力雷达的轻量表达。',
    unitSuffix: ' 分',
    refreshSpread: 1.7,
    items: [
      BubbleSceneItem(name: 'Flutter', baseValue: 7.8),
      BubbleSceneItem(name: 'Backend', baseValue: 4.6),
      BubbleSceneItem(name: 'Testing', baseValue: -2.3),
      BubbleSceneItem(name: 'AI', baseValue: 8.9),
      BubbleSceneItem(name: 'Infra', baseValue: 3.1),
      BubbleSceneItem(name: 'Data', baseValue: 5.4),
      BubbleSceneItem(name: 'Design', baseValue: -1.5),
      BubbleSceneItem(name: 'Product', baseValue: 2.2),
    ],
  ),
};
