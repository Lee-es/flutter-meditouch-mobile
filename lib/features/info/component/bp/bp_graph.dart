import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:meditouch/core/utils/cast.dart';
import 'package:meditouch/data/model/bp.dart';
import 'package:meditouch/providers/bp_graph_mode_notifier.dart';
import 'package:meditouch/providers/bp_notifier.dart';

/// ─────────────────────────────────────────────
/// 그래프 섹션 (Riverpod 버전)
///  - 데이터 소스: bpProvider (RAW / 주평균 / 월평균 모두 Bp 리스트)
///  - 모드: bpGraphModeProvider (일/주/월)
///  - 데이터 없어도 항상 그래프 틀 표시 (축 + 그리드만 보이게)
/// ─────────────────────────────────────────────
class GraphSection extends ConsumerStatefulWidget {
  const GraphSection({super.key});

  @override
  ConsumerState<GraphSection> createState() => _GraphSectionState();
}

class _GraphSectionState extends ConsumerState<GraphSection> {
  static const int kWindow = 5; // 화면에 항상 보여줄 X축 틱 수

  @override
  Widget build(BuildContext context) {
    final bpState = ref.watch(bpProvider);

    final mode = ref.watch(bpGraphModeProvider);

    // ── 모드별 데이터/포맷 분기 (이 부분은 그대로 유지)
    late final List<Bp> sourceList;
    final DateFormat xAxisFormat = DateFormat('yyyy-MM-dd HH:mm');
    late final String Function(Bp) tooltipTitleBuilder;

    switch (mode) {
      case BpGraphMode.day:
        sourceList = bpState.items;
        tooltipTitleBuilder = (p) => DateFormat('MM/dd HH:mm').format(p.dataDt);
        break;
      case BpGraphMode.weekly:
        sourceList = bpState.weeklyAverages;
        tooltipTitleBuilder = (p) =>
            '${Cast.formatWeekOfMonthLabel(p.dataDt)} 평균';
        break;
      case BpGraphMode.monthly:
        sourceList = bpState.monthlyAverages;
        tooltipTitleBuilder = (p) =>
            '${DateFormat('yyyy.MM').format(p.dataDt)}월 평균';
        break;
    }

    final seriesData = sourceList.reversed.toList(growable: false);

    return Container(
      height: 400.h,
      color: Colors.white,
      child: Column(
        children: [
          // ── 상단 범례
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(40),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 3,
                    offset: Offset(0, 1),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildLegendDot(const Color(0xFF87CEFA), '수축, 이완'),
                  const SizedBox(width: 12),
                  _buildLegendDot(const Color(0xFFFFC0CC), '맥박'),
                ],
              ),
            ),
          ),

          // ── 차트 (데이터 없어도 항상 그림)
          Expanded(
            child: SfCartesianChart(
              // 해당 파라미터 값을 추가하면 그래프를 항상 재 렌더링 한다.
              key: ValueKey(mode),
              plotAreaBorderWidth: 0,
              legend: const Legend(isVisible: false),

              // ── 트랙볼: builder만 사용(tooltipSettings 미사용)
              trackballBehavior: TrackballBehavior(
                enable: true,
                activationMode: ActivationMode.singleTap,
                lineType: TrackballLineType.vertical,
                tooltipDisplayMode: TrackballDisplayMode.groupAllPoints,
                builder: (BuildContext context, TrackballDetails details) {
                  // groupAllPoints 모드에 안전한 인덱스 추출
                  final g = details.groupingModeInfo;
                  final list = g?.currentPointIndices;
                  final int? idx = (list != null && list.isNotEmpty)
                      ? list.first
                      : details.pointIndex;

                  if (idx == null || idx < 0 || idx >= seriesData.length) {
                    // 데이터가 없거나 인덱스 범위를 벗어나면 아무것도 표시하지 않음
                    return const SizedBox.shrink();
                  }
                  final p = seriesData[idx];

                  return Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.85),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // 모드별 타이틀(일/주/월)
                        Text(
                          tooltipTitleBuilder(p),
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '상태: ${p.status.label}',
                          style: const TextStyle(color: Colors.white),
                        ),
                        Text(
                          '수축기 혈압: ${p.high} mmHg',
                          style: const TextStyle(color: Colors.white),
                        ),
                        Text(
                          '이완기 혈압: ${p.low} mmHg',
                          style: const TextStyle(color: Colors.white),
                        ),
                        Text(
                          '맥박: ${p.pulse} bpm',
                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  );
                },
              ),

              // ── X축: 모드에 따라 포맷만 다르게, 데이터 없어도 축은 항상 보이도록
              primaryXAxis: DateTimeCategoryAxis(
                dateFormat: xAxisFormat,
                intervalType: DateTimeIntervalType.auto,
                // 강제 라벨 개수 지정 및 사이즈 축소
                desiredIntervals: 5,
                autoScrollingDelta: kWindow,
                autoScrollingMode: AutoScrollingMode.end,
                edgeLabelPlacement: EdgeLabelPlacement.shift,
                majorTickLines: const MajorTickLines(size: 0),
                axisLine: const AxisLine(width: 0),
                majorGridLines: const MajorGridLines(width: 0.5),
                labelStyle: const TextStyle(
                  color: Color(0xFF111111),
                  fontSize: 10,
                  height: 1.1,
                  letterSpacing: -0.5,
                  fontWeight: FontWeight.w400,
                ),

                // 여기서 모드별 라벨 관리
                axisLabelFormatter: (AxisLabelRenderDetails args) {
                  final rawLabel = args.text;
                  final dt = xAxisFormat.parse(rawLabel);

                  late final String label;

                  switch (mode) {
                    case BpGraphMode.day:
                      label = DateFormat('MM.dd\nHH:mm').format(dt);
                      break;

                    case BpGraphMode.weekly:
                      label = Cast.formatWeekOfMonthLabel(dt); // 헬퍼 함수
                      break;

                    case BpGraphMode.monthly:
                      label = DateFormat('yyyy.MM').format(dt);
                      break;
                  }

                  return ChartAxisLabel(label, args.textStyle);
                },
              ),

              // ── Y축: 혈압/맥박 공용
              primaryYAxis: const NumericAxis(
                minimum: 20,
                maximum: 200,
                interval: 20,
                majorGridLines: MajorGridLines(width: 0.5),
                labelStyle: TextStyle(
                  color: Color(0xFF111111),
                  fontSize: 10,
                  height: 1.1,
                  letterSpacing: -0.5,
                  fontWeight: FontWeight.w400,
                ),
                plotBands: [
                  PlotBand(
                    start: 120,
                    end: 120,
                    isVisible: true,
                    dashArray: [5, 10],
                    borderWidth: 2,
                    borderColor: Color(0xff7DBA68),
                    color: Colors.transparent,
                  ),
                  PlotBand(
                    start: 80,
                    end: 80,
                    isVisible: true,
                    dashArray: [5, 10],
                    borderWidth: 2,
                    borderColor: Color(0xff7DBA68),
                    color: Colors.transparent,
                  ),
                ],
              ),

              // ── 시리즈: RangeColumn(혈압), Line(맥박)
              // 데이터가 비어있으면 축 + 그리드만 보이는 "빈 그래프"가 된다.
              series: [
                RangeColumnSeries<Bp, DateTime>(
                  name: '혈압(수축~이완)',
                  width: 0.15,
                  spacing: 0.25,
                  dataSource: seriesData,
                  xValueMapper: (d, _) => d.dataDt,
                  lowValueMapper: (d, _) => d.low.toDouble(),
                  highValueMapper: (d, _) => d.high.toDouble(),
                  borderRadius: const BorderRadius.all(Radius.circular(4)),
                  onRendererCreated: (ctrl) => {},
                  color: const Color(0xFF87CEFA),
                ),
                LineSeries<Bp, DateTime>(
                  name: '맥박',
                  dataSource: seriesData,
                  xValueMapper: (d, _) => d.dataDt,
                  yValueMapper: (d, _) => d.pulse.toDouble(),
                  width: 2,
                  markerSettings: const MarkerSettings(
                    isVisible: true,
                    width: 6,
                    height: 6,
                    shape: DataMarkerType.circle,
                  ),
                  onRendererCreated: (ctrl) => {},
                  color: const Color(0xFFFF7DA0),
                ),
              ],

              // 확대/줌 비활성, 가로 스크롤만
              zoomPanBehavior: ZoomPanBehavior(
                enablePanning: true,
                enablePinching: false,
                enableDoubleTapZooming: false,
                zoomMode: ZoomMode.x,
              ),
            ),
          ),

          const SizedBox(height: 10),

          // ── 하단 세그먼트 스위치 (일/주/월)
          // GraphSection build 마지막 부분
          _BpSegmentedSwitch(
            currentMode: mode,
            onChanged: (idx) {
              final notifier = ref.read(bpGraphModeProvider.notifier);
              switch (idx) {
                case 0:
                  notifier.setDay();
                  break;
                case 1:
                  notifier.setWeekly();
                  break;
                case 2:
                  notifier.setMonthly();
                  break;
              }
            },
          ),
        ],
      ),
    );
  }

  /// 범례 도형
  Widget _buildLegendDot(Color color, String text) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(shape: BoxShape.circle, color: color),
        ),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(
            fontSize: 10,
            color: Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

/// ─────────────────────────────────────────────
/// 세그먼트 스위치 (일 / 주 / 월)
///  - 내부 상태를 갖지 않고, 외부에서 현재 모드를 받는 Stateless
///  - Single source of truth: bpGraphModeProvider
/// ─────────────────────────────────────────────
class _BpSegmentedSwitch extends StatelessWidget {
  const _BpSegmentedSwitch({
    required this.currentMode,
    required this.onChanged,
  });

  final BpGraphMode currentMode;
  final List<String> items = const ['일', '주', '월'];
  final ValueChanged<int> onChanged;
  final double height = 40;
  final EdgeInsets padding = const EdgeInsets.fromLTRB(24, 10, 24, 10);

  int get _index {
    switch (currentMode) {
      case BpGraphMode.day:
        return 0;
      case BpGraphMode.weekly:
        return 1;
      case BpGraphMode.monthly:
        return 2;
    }
  }

  static const _blue = Color(0xff227EFF);

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(height / 2);

    return Padding(
      padding: padding,
      child: SizedBox(
        height: height,
        child: LayoutBuilder(
          builder: (context, c) {
            final segW = c.maxWidth / items.length;

            return Stack(
              children: [
                // 바깥 흰색 캡슐 + 그림자
                Container(
                  decoration: ShapeDecoration(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    shadows: const [
                      BoxShadow(
                        color: Color(0x3F000000),
                        blurRadius: 2,
                        offset: Offset(0, 2),
                        spreadRadius: 0,
                      ),
                    ],
                  ),
                ),
                // 선택된 파란 캡슐
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOut,
                  left: segW * _index,
                  top: 0,
                  width: segW,
                  height: height,
                  child: Container(
                    decoration: BoxDecoration(
                      color: _blue,
                      borderRadius: radius,
                    ),
                  ),
                ),
                // 탭 영역 + 라벨
                Row(
                  children: List.generate(items.length, (i) {
                    final selected = i == _index;
                    return Expanded(
                      child: InkWell(
                        borderRadius: radius,
                        onTap: () {
                          if (_index == i) return;
                          onChanged(i);
                        },
                        child: Center(
                          child: AnimatedDefaultTextStyle(
                            duration: const Duration(milliseconds: 150),
                            style: TextStyle(
                              color: selected ? Colors.white : _blue,
                              fontSize: 16,
                              fontFamily: 'Pretendard',
                              fontWeight: FontWeight.w500,
                              height: 1.50,
                              letterSpacing: -0.40,
                            ),
                            child: Text(items[i]),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
