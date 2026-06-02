import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:meditouch/core/base/base_consumer_screen.dart';
import 'package:meditouch/core/extension/l10n_ext.dart';
import 'package:meditouch/core/theme/app_theme.dart';
import 'package:meditouch/core/widget/button_icon.dart';
import 'package:meditouch/features/info/component/bp/bp_calender_modal.dart';
import 'package:meditouch/features/info/component/bp/bp_info_modal.dart';
import 'package:meditouch/features/info/component/bp/bp_seqment_small_card.dart';
import 'package:meditouch/features/info/component/info_app_bar.dart';
import 'package:meditouch/features/info/component/value_small_card.dart';
import 'package:meditouch/providers/bp_notifier.dart';
import 'package:meditouch/core/utils/cast.dart';
import 'package:meditouch/core/widget/bottom_bar.dart';
import 'package:meditouch/core/widget/show_modal_bottom.dart';
import 'package:meditouch/data/model/bp.dart';
import 'package:meditouch/features/info/component/bp/bp_graph.dart';
import 'package:meditouch/features/info/component/bp/bp_guide_panel.dart';
import 'package:meditouch/features/info/component/bp/bp_input_modal.dart';

class BpInfoScreen extends BaseConsumerScreen {
  const BpInfoScreen({super.key});

  @override
  BaseConsumerScreenState<BpInfoScreen> createState() => _BpInfoScreenState();
}

class _BpInfoScreenState extends BaseConsumerScreenState<BpInfoScreen> {
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    ref.read(bpProvider.notifier).loadMonth();
    ref.read(bpProvider.notifier).loadWeek();
  }

  @override
  void onDispose() {
    super.onDispose();
  }

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context) {
    // TODO: implement buildAppBar
    final l10n = context.l10n;
    final bpState = ref.watch(bpProvider);
    final items = bpState.items;
    return InfoAppBar(
      titleText: l10n.bp,
      onBack: () => context.go('/home'),
      onOpenList: () => showBottomModal(
        context: context,
        widget: BpInfoModal(bp: items),
      ),
    );
  }

  @override
  Widget? buildBottomNavigationBar(BuildContext context) {
    return const BottomBar(location: 'home');
  }

  @override
  Widget buildBody(BuildContext context, WidgetRef ref) {
    final bpState = ref.watch(bpProvider);
    final List<Bp> bpList = bpState.items;
    final l10n = context.l10n;
    final Bp? bpFirst = bpList.isNotEmpty ? bpList.first : null;
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 56.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              const SizedBox(width:48),
              SizedBox(
                height: 56.h,
                child: InkWell(
                  onTap: () => showBottomModal(
                    context: context,
                    widget: BpCalenderModal(bpList: bpList),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        Cast.formatDateTime(bpFirst?.dataDt),
                        style: AppTextStyles.dateTimeTitle,
                      ),
                      const SizedBox(width: 6),
                      SvgPicture.asset(AppAssets.iconsCalendar),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              SizedBox(
                height: 56.h,
                child: ButtonIcon(
                  icon: AppAssets.iconsPlus,
                  width: 32,
                  height: 32,
                  onPressed: () => openBpInputSheet(context, ref),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Container(
            color: AppColors.backgroundWhite,
            child: ListView(
              children: [
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    BpSegmentSmallCard(bpStatus: bpFirst?.status),
                    const SizedBox(width: 15),
                    ValueSmallCard(
                      iconColor: AppColors.backgroundPink,
                      icon: AppAssets.iconsHeartRed,
                      value: Cast.numOrDash(bpFirst?.pulse),
                      unit: l10n.pulseUnit,
                      label: l10n.pulse,
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ValueSmallCard(
                      iconColor: AppColors.backgroundPeach,
                      icon: AppAssets.iconsArrowUpFill,
                      value: Cast.numOrDash(bpFirst?.high),
                      unit: l10n.bpUnit,
                      label: l10n.bpHigh,
                    ),
                    const SizedBox(width: 15),
                    ValueSmallCard(
                      iconColor: AppColors.backgroundCloudyBlue,
                      icon: AppAssets.iconsArrowDownFill,
                      value: Cast.numOrDash(bpFirst?.low),
                      unit: l10n.bpUnit,
                      label: l10n.bpLow,
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                const GraphSection(),
                const SizedBox(height: 30),
                BpGuidePanel(status: bpFirst?.status),
                const SizedBox(height: 30),
                SizedBox(
                  width: 327.w,
                  height: 250.h,
                  child: Image.asset('assets/images/mmhg-graph-2.png'),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 30.h),
      ],
    );
  }
}

Future<void> openBpInputSheet(BuildContext context, WidgetRef notifier) {
  final bpState = notifier.read(bpProvider.notifier);
  return showBottomModal(
    context: context,
    widget: BpMeasurementInputSheet(
      onSubmit: (result) async {
        final nav = Navigator.of(context);
        await bpState.create(data: result);
        nav.maybePop();
      },
    ),
  );
}
