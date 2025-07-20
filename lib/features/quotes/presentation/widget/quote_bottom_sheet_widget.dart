import 'package:flutter/material.dart';
import 'package:wellness_app/core/constants/default_values.dart';

import '../../../../common/widget/svg_assets_widget.dart';
import '../../../../core/constants/assets_source.dart';

class QuoteBottomSheetWidget extends StatelessWidget {
  const QuoteBottomSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: kDefault16VerticalSpace),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 20,
        children: [
          SvgAssetsWidget(svgPath: AssetsSource.svgAssetsSource.favoriteSvg),
          SvgAssetsWidget(
            svgPath: AssetsSource.svgAssetsSource.copyClipBoardSvg,
          ),
        ],
      ),
    );
  }
}
