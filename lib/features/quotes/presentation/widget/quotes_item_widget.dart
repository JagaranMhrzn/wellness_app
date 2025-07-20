import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wellness_app/core/utils/extension/widget_extension.dart';
import 'package:wellness_app/features/quotes/domain/dao/quotes_dao.dart';

import '../../../../common/widget/svg_assets_widget.dart';
import '../../../../core/constants/assets_source.dart';
import '../../../../core/constants/default_values.dart';

class QuotesItemWidget extends StatelessWidget {
  final QuotesDao quotesDao;

  const QuotesItemWidget({super.key, required this.quotesDao});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: kDefault16HorizontalSpace),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyle(fontSize: 20, color: Colors.white),
                  children: [
                    TextSpan(text: '❝ '), // Opening quote
                    TextSpan(
                      text: quotesDao.quote ?? '',
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                    TextSpan(text: ' ❞'), // Closing quote
                  ],
                ),
              ),
              12.verticalSpace,
              Text(
                "- ${quotesDao.author ?? ''}",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white70,
                  height: 1.8,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ).center(),
        Align(
          alignment: Alignment.topRight,
          child: Container(
            margin: EdgeInsets.symmetric(
              horizontal: kDefault8HorizontalSpace,
              vertical: kDefault16VerticalSpace,
            ).copyWith(top: 20),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              // borderRadius: BorderRadius.circular(10),
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.2),
            ),
            child: SvgAssetsWidget(
              svgPath: AssetsSource.svgAssetsSource.speakerSvg,
            ),
          ).onTap(() {}),
        ),
      ],
    );
  }
}
