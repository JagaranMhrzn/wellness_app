import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../constants/default_values.dart';

extension WidgetExtension on Widget {
  Center center() => Center(child: this);

  InkWell onTap(GestureTapCallback callback, {VoidCallback? onLongPress}) =>
      InkWell(onTap: callback, onLongPress: onLongPress, child: this);

  Padding padLeft({double? left}) => Padding(
    padding: EdgeInsets.only(left: left ?? kDefault16HorizontalSpace),
    child: this,
  );

  Padding padRight({double? right}) => Padding(
    padding: EdgeInsets.only(right: right ?? kDefault16HorizontalSpace),
    child: this,
  );

  Padding padTop({double? top}) => Padding(
    padding: EdgeInsets.only(top: top ?? kDefault16VerticalSpace),
    child: this,
  );

  Padding padBottom({double? bottom}) => Padding(
    padding: EdgeInsets.only(bottom: bottom ?? kDefault16VerticalSpace),
    child: this,
  );

  Padding padAll(SizedBox verticalSpaceFromWidth, {double? value}) => Padding(
    padding: EdgeInsets.all(value ?? kDefault8HorizontalSpace),
    child: this,
  );

  Padding padZero() => Padding(padding: EdgeInsets.zero, child: this);

  Padding padHorizontal({double? horizontal}) => Padding(
    padding: EdgeInsets.symmetric(
      horizontal: horizontal ?? kDefault16HorizontalSpace,
    ),
    child: this,
  );

  Padding padVertical({double? vertical}) => Padding(
    padding: EdgeInsets.symmetric(
      vertical: vertical ?? kDefault16VerticalSpace,
    ),
    child: this,
  );

  SizedBox get defaultVerticalSpace => SizedBox(height: 10.h);

  SizedBox get defaultHorizontalSpace => SizedBox(width: 10.w);

  /// set visibility
  Widget visible(bool visible, {Widget? defaultWidget}) {
    return visible ? this : (defaultWidget ?? const SizedBox());
  }
}
