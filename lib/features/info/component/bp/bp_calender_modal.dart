import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import 'package:meditouch/core/theme/app_theme.dart';
import 'package:meditouch/core/widget/show_modal_bottom.dart';
import 'package:meditouch/data/model/bp.dart';
import 'package:meditouch/features/info/component/memo_update_modal.dart';
import 'package:meditouch/features/info/component/bp/bp_info_card.dart';
import 'package:meditouch/providers/bp_notifier.dart';

class BpCalenderModal extends ConsumerStatefulWidget {
  const BpCalenderModal({super.key, required this.bpList});

  /// 전체 혈압 이력 (여러 날짜 포함)
  final List<Bp> bpList;

  @override
  ConsumerState<BpCalenderModal> createState() => _BpCalenderModalState();
}

class _BpCalenderModalState extends ConsumerState<BpCalenderModal> {
  /// 날짜별 BP 리스트 (KST 기준 DayOnly)
  late final Map<DateTime, List<Bp>> _bpByDate;

  late DateTime _selectedDay; // 현재 선택된 날짜 (DayOnly)
  late DateTime _focusedDay; // 캘린더가 보고 있는 달의 기준 날짜

  @override
  void initState() {
    super.initState();
    _groupByDate();
    _initSelectedAndFocusedDay();
  }

  DateTime _dateOnly(DateTime dt) => DateTime(dt.year, dt.month, dt.day);

  void _groupByDate() {
    _bpByDate = {};

    final list = widget.bpList;
    if (list.isEmpty) {
      return;
    }

    for (final bp in list) {
      final key = _dateOnly(bp.dataDt);
      _bpByDate.putIfAbsent(key, () => []).add(bp);
    }

    for (final entry in _bpByDate.entries) {
      entry.value.sort((a, b) => b.dataDt.compareTo(a.dataDt)); // 내림차순
    }
  }

  void _initSelectedAndFocusedDay() {
    final today = _dateOnly(DateTime.now());

    if (_bpByDate.containsKey(today)) {
      _selectedDay = today;
    } else if (_bpByDate.isNotEmpty) {
      // 가장 최근 날짜
      _selectedDay = _bpByDate.keys.reduce((a, b) => a.isAfter(b) ? a : b);
    } else {
      _selectedDay = today;
    }

    _focusedDay = _selectedDay;
  }

  List<Bp> get _selectedDayBpList => _bpByDate[_selectedDay] ?? const <Bp>[];

  void _onTodayPressed() {
    final today = _dateOnly(DateTime.now());
    setState(() {
      _selectedDay = today;
      _focusedDay = today;
    });
  }

  @override
  Widget build(BuildContext context) {
    final selectedLabel = DateFormat(
      'yyyy년 M월 d일 EEEE',
      'ko_KR',
    ).format(_selectedDay);

    // showBottomModal 의 initialChildSize 0.92 와 맞춰서 높이 고정
    final sheetHeight = MediaQuery.of(context).size.height * 0.92;

    return SizedBox(
      height: sheetHeight,
      child: Column(
        children: [
          const SizedBox(height: 8),

          // ───── 헤더 (X, 제목, 오늘 버튼) ─────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.close, color: AppColors.textBlue),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                const Spacer(),
                TextButton(
                  onPressed: _onTodayPressed,
                  child: Text(
                    '오늘',
                    style: AppTextStyles.dateTime.copyWith(
                      fontSize: 20,
                      color: AppColors.textBlue,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ───── 캘린더 ─────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TableCalendar<Bp>(
              locale: 'ko_KR',
              firstDay: DateTime.utc(2000, 1, 1),
              lastDay: DateTime.utc(2100, 12, 31),
              focusedDay: _focusedDay,
              startingDayOfWeek: StartingDayOfWeek.sunday,
              headerStyle: const HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                leftChevronVisible: true,
                rightChevronVisible: true,
              ),
              calendarStyle: const CalendarStyle(
                outsideDaysVisible: true,
                isTodayHighlighted: true,
              ),

              selectedDayPredicate: (day) =>
                  isSameDay(_selectedDay, _dateOnly(day)),

              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = _dateOnly(selectedDay);
                  _focusedDay = focusedDay;
                });
              },

              eventLoader: (day) {
                final key = _dateOnly(day);
                return _bpByDate[key] ?? const <Bp>[];
              },

              calendarBuilders: CalendarBuilders(
                selectedBuilder: (context, day, focusedDay) {
                  return _buildDayCircle(
                    day,
                    background: const Color(0xFF227EFF),
                    textColor: Colors.white,
                  );
                },
                todayBuilder: (context, day, focusedDay) {
                  return _buildDayCircle(
                    day,
                    background: Colors.white,
                    textColor: const Color(0xFF227EFF),
                    borderColor: const Color(0xFF227EFF),
                  );
                },
                markerBuilder: (context, day, events) {
                  if (events.isEmpty) return const SizedBox.shrink();

                  // BP 데이터 개수에 따라 최대 3개 점
                  final count = events.length >= 3 ? 3 : events.length;

                  return Positioned(
                    bottom: 4,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(count, (i) {
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 1.5),
                          width: 4,
                          height: 4,
                          decoration: const BoxDecoration(
                            color: Color(0xFF227EFF),
                            shape: BoxShape.circle,
                          ),
                        );
                      }),
                    ),
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 8),

          // ───── 선택된 날짜 바 ─────
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8),
            color: const Color(0xFF227EFF),
            child: Center(
              child: Text(
                selectedLabel,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

          // ───── 여기부터는 스크롤 영역 (선택한 날 BP 카드 리스트) ─────
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: _buildBpListScrollable(),
            ),
          ),

          const SizedBox(height: 80),
        ],
      ),
    );
  }

  /// 날짜 셀 스타일 (선택 / 오늘 공용)
  Widget _buildDayCircle(
    DateTime day, {
    required Color background,
    required Color textColor,
    Color? borderColor,
  }) {
    return Container(
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: background,
        shape: BoxShape.circle,
        border: borderColor != null
            ? Border.all(color: borderColor, width: 1.5)
            : null,
      ),
      alignment: Alignment.center,
      child: Text(
        '${day.day}',
        style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
      ),
    );
  }

  /// 선택된 날짜의 BP 카드들 / Empty 상태 (이 영역만 스크롤)
  Widget _buildBpListScrollable() {
    final items = _selectedDayBpList;
    final notifier = ref.read(bpProvider.notifier);

    if (items.isEmpty) {
      return const Center(
        child: Text(
          '선택한 날짜의 혈압 기록이 없습니다.',
          style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 14),
        ),
      );
    }

    return ListView.separated(
      itemCount: items.length,
      padding: const EdgeInsets.only(top: 8, bottom: 8, left: 12, right: 12),
      physics: const ClampingScrollPhysics(),
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final bp = items[index];

        return BpInfoCard(
          data: bp,
          onTapMemo: (ctx) async {
            final newMemo = await showBottomModal(
              context: context,
              widget: MemoUpdateModal(initialMemo: bp.memo),
            );

            // 취소 or 변경 없음
            if (newMemo == null || newMemo == bp.memo) {
              return;
            }

            // 로컬 리스트 업데이트
            final updatedBp = bp.copyWith(memo: newMemo);
            setState(() {
              items[index] = updatedBp;
            });

            // 리모트/로컬 저장 (Riverpod Notifier)
            await notifier.updateMemo(data: updatedBp);

            if (!mounted) return;

          },
        );
      },
    );
  }
}
