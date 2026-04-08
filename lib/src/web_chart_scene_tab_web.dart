import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_data_graph/flutter_data_graph.dart';

class WebChartSceneTab extends StatefulWidget {
  const WebChartSceneTab({super.key});

  @override
  State<WebChartSceneTab> createState() => _WebChartSceneTabState();
}

class _WebChartSceneTabState extends State<WebChartSceneTab> {
  int _windowHours = 24;
  late List<List<num?>> _data;

  @override
  void initState() {
    super.initState();
    _data = _buildTemperatureData(_windowHours);
  }

  void _switchWindow(int hours) {
    setState(() {
      _windowHours = hours;
      _data = _buildTemperatureData(hours);
    });
  }

  double get _peakValue => _seriesValues(1).reduce(math.max);

  double get _averageValue {
    final values = _seriesValues(1);
    final sum = values.fold<double>(0, (total, value) => total + value);
    return sum / values.length;
  }

  double get _latestSpread {
    final latest = _data.last;
    final firstSeries = (latest[1] ?? 0).toDouble();
    final secondSeries = (latest[2] ?? 0).toDouble();
    return (firstSeries - secondSeries).abs();
  }

  List<double> _seriesValues(int index) {
    return _data
        .map((row) => (row[index] ?? 0).toDouble())
        .toList(growable: false);
  }

  GraphConfiguration _buildConfiguration() {
    final tickIncrement = math.max(60, (_windowHours * 60) ~/ 6).toDouble();

    return GraphConfiguration(
      xLabel: '时间轴',
      backgroundColor: const Color(0xFFFFFCF6),
      xAxisConfig: AxisConfiguration.withIncrement(
        increment: tickIncrement,
        labelFormatter: _formatMinuteLabel,
        axisLabelColor: const Color(0xFF556067),
        axisLineColor: const Color(0xFFB5C0C6),
        gridLineColor: const Color(0xFFDDE4E8),
        gridLinePattern: const [4, 6],
      ),
      yAxisConfig: AxisConfiguration.withIncrement(
        increment: 2,
        labelFormatter: (value) => '${value.toStringAsFixed(0)}°C',
        valueFormatter: (value, _) => '${value.toStringAsFixed(1)}°C',
        axisLabelColor: const Color(0xFF556067),
        axisLabelWidth: 64,
        axisLineColor: const Color(0xFFB5C0C6),
        gridLineColor: const Color(0xFFDDE4E8),
      ),
      series: const [
        SeriesConfiguration(
          name: '传感器 A',
          color: Color(0xFF2563EB),
          strokeWidth: 2.4,
        ),
        SeriesConfiguration(
          name: '传感器 B',
          color: Color(0xFFD97706),
          strokeWidth: 2.2,
          strokePattern: [10, 6],
        ),
      ],
      highlightSeriesOpts: SeriesConfiguration.highlight(
        strokeWidth: 4,
        drawPoints: true,
        pointSize: 3,
        highlightCircleSize: 4,
      ),
      legendConfig: const LegendConfiguration(
        type: LegendType.always,
        right: '16px',
        top: '16px',
        padding: '10px 12px',
        border: '1px solid #D4DDE2',
        borderRadius: '14px',
        backgroundColor: Color(0xFFF8F2E8),
      ),
      extraLines: const [
        ExtraLineConfiguration(
          yValue: 32,
          color: Color(0xFF1E8E5A),
          strokeWidth: 2,
          strokePattern: [8, 8],
        ),
        ExtraLineConfiguration(
          yValue: 36,
          color: Color(0xFFC6543E),
          strokeWidth: 2,
          strokePattern: [8, 8],
        ),
      ],
      valueFormatter: (value, series) =>
          '$series ${value.toStringAsFixed(1)}°C',
      rightGap: 10,
    );
  }

  String _formatMinuteLabel(double value) {
    final totalMinutes = value.round();
    final hour = (totalMinutes ~/ 60).toString().padLeft(2, '0');
    final minute = (totalMinutes % 60).toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(26),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              gradient: const LinearGradient(
                colors: [Color(0xFFEAF4FF), Color(0xFFF8E8D2)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Web 大数据图表：生产线温度监控',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
                ),
                SizedBox(height: 10),
                Text(
                  '这里用 flutter_data_graph 模拟每分钟采样的双路传感器数据。'
                  '重点不是配色，而是验证它在 Web 端处理长时间序列、缩放和平移时的交互表现。',
                  style: TextStyle(
                    height: 1.6,
                    fontSize: 15,
                    color: Color(0xFF4F5A60),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _MetricCard(
                label: '采样点数',
                value: '${_data.length} 点',
                color: const Color(0xFF2563EB),
              ),
              _MetricCard(
                label: '峰值温度',
                value: '${_peakValue.toStringAsFixed(1)}°C',
                color: const Color(0xFFC6543E),
              ),
              _MetricCard(
                label: '平均温度',
                value: '${_averageValue.toStringAsFixed(1)}°C',
                color: const Color(0xFF1E8E5A),
              ),
              _MetricCard(
                label: '末端差值',
                value: '${_latestSpread.toStringAsFixed(1)}°C',
                color: const Color(0xFF8A5A28),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: const Color(0xFFE4DCCF)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '时间窗口',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                SegmentedButton<int>(
                  segments: const [
                    ButtonSegment<int>(value: 6, label: Text('6 小时')),
                    ButtonSegment<int>(value: 12, label: Text('12 小时')),
                    ButtonSegment<int>(value: 24, label: Text('24 小时')),
                  ],
                  selected: {_windowHours},
                  onSelectionChanged: (selected) =>
                      _switchWindow(selected.first),
                ),
                const SizedBox(height: 12),
                const Text(
                  '图表支持滚轮缩放、拖动平移和悬浮高亮。参考线分别表示舒适区上限 32°C 和预警线 36°C。',
                  style: TextStyle(height: 1.6, color: Color(0xFF596469)),
                ),
                const SizedBox(height: 18),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth.isFinite
                        ? math.max(constraints.maxWidth - 2, 320)
                        : 960.0;

                    return DataGraph(
                      width: width.toDouble(),
                      height: 400,
                      data: _data,
                      clipBehavior: Clip.hardEdge,
                      padding: const EdgeInsets.fromLTRB(18, 18, 18, 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFCF6),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: const Color(0xFFD9E2E6)),
                      ),
                      config: _buildConfiguration(),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

List<List<num?>> _buildTemperatureData(int hours) {
  final points = hours * 60;

  return List.generate(points, (index) {
    final minute = index.toDouble();
    final sensorA =
        28.5 +
        math.sin(index / 24) * 2.6 +
        math.cos(index / 75) * 1.3 +
        (index % 97 == 0 ? 2.4 : 0);
    final sensorB =
        27.7 +
        math.cos(index / 28) * 2.1 +
        math.sin(index / 82) * 1.1 +
        (index % 131 == 0 ? 1.6 : 0);

    return [
      minute,
      double.parse(sensorA.toStringAsFixed(2)),
      double.parse(sensorB.toStringAsFixed(2)),
    ];
  });
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: color.withValues(alpha: 0.18)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }
}
