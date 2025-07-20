interface class SvgAssetsSource {
  static final String _basePath = 'assets/svg/';
  String copyClipBoardSvg = '${_basePath}copy.svg';
  String favoriteSvg = '${_basePath}favorite.svg';
  String shareSvg = '${_basePath}share.svg';
  String speakerSvg = '${_basePath}speaker.svg';
  String swipeUpSvg = '${_basePath}swipe_up.svg';
  String swipeDownSvg = '${_basePath}swipe_down.svg';
  String userGroupSvg = '${_basePath}user_group.svg';
  String ideaSvg = '${_basePath}idea.svg';
  String healthSvg = '${_basePath}health.svg';
}

class AssetsSource {
  AssetsSource._();

  static SvgAssetsSource get svgAssetsSource => SvgAssetsSource();
}
