import 'package:flutter/material.dart';

class WebChartSceneTab extends StatelessWidget {
  const WebChartSceneTab({super.key});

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
                colors: [Color(0xFFEAF2FA), Color(0xFFF7E9D3)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Web 大数据图表',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
                ),
                SizedBox(height: 10),
                Text(
                  'flutter_data_graph 底层依赖 Dygraph.js 和 Dart/JS 互操作，因此最适合在 Flutter Web 中运行。'
                  '为了保证这个 demo 在移动端和桌面端也能正常启动，这里会展示说明面板，而不是强行渲染图表。',
                  style: TextStyle(
                    height: 1.6,
                    fontSize: 15,
                    color: Color(0xFF4E5960),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: const Color(0xFFE4DCCF)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.web_asset_rounded, size: 24),
                    SizedBox(width: 10),
                    Text(
                      '当前不是 Web 构建目标',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 14),
                Text(
                  '如果你要查看文章中“海量时间序列 + 缩放平移”的完整效果，请直接用 Chrome 启动：',
                  style: TextStyle(height: 1.6),
                ),
                SizedBox(height: 16),
                _CommandCard(command: 'flutter run -d chrome'),
                SizedBox(height: 16),
                Text(
                  '这个兼容层的目的，是让同一个项目在非 Web 平台也能打开并预览其他页面，而不是因为 JS 图表库直接编译失败。',
                  style: TextStyle(height: 1.6, color: Color(0xFF5B666C)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CommandCard extends StatelessWidget {
  const _CommandCard({required this.command});

  final String command;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F4ED),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Icon(Icons.terminal),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              command,
              style: const TextStyle(
                fontFamily: 'monospace',
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
