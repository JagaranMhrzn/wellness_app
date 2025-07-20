import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wellness_app/common/widget/svg_assets_widget.dart';
import 'package:wellness_app/core/constants/assets_source.dart';

class SwipeUpHintWidget extends StatefulWidget {
  final bool visible;

  const SwipeUpHintWidget({super.key, this.visible = true});

  @override
  _SwipeUpHintWidgetState createState() => _SwipeUpHintWidgetState();
}

class _SwipeUpHintWidgetState extends State<SwipeUpHintWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);

    _slideAnimation = Tween<Offset>(begin: Offset(0, 0), end: Offset(0, -0.2))
        .animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeInOut,
          ),
        );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant SwipeUpHintWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.visible) {
      _animationController.repeat(reverse: true);
    } else {
      _animationController.stop();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.visible) return SizedBox.shrink();

    return SlideTransition(
      position: _slideAnimation,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icon(Icons.keyboard_arrow_up, size: 48, color: Colors.white70),
          SvgAssetsWidget(
            svgPath: AssetsSource.svgAssetsSource.swipeUpSvg,
            color: Colors.white70,
          ),
          10.verticalSpace,
          Text(
            "Swipe up",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 18.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
