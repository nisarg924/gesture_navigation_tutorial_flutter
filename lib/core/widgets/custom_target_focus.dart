import 'package:smartdry/core/widgets/gesture_suggestion_icon.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';
import 'package:flutter/material.dart';
import '../constants/dimensions.dart';

TargetFocus buildTargetFocus({
  required String identify,
  required GlobalKey keyTarget,
  required void Function(TapDownDetails) onTap,
  required int tutorialIndex,
  required double mw,
  required double mh,
  required TutorialCoachMarkController? Function() getController,
  required void Function(TutorialCoachMarkController) setController,
  required void Function(int) setCurrentIndex,
  double? radius,
  String? overlayText,
  String? image,
  double? leftPaddingOfArrow,
  double? rightPaddingOfArrow,
  double? leftPaddingOfOverlayText,
  double? rightPaddingOfOverlayText,
  double? topPaddingOfOverlayText,
  bool isHome = false,
  bool isNotFloatingActionButton= true,
  bool isFab1 = false //for second floating action button tutorial to be used
}) {

  List<Widget> buildHomeTutorial() {// same as your BottomAppBar height
  return [
    Positioned(
      top: (mh*0.5),
      left: Dimensions.w16,
      right: Dimensions.w16,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          GestureSuggestionIcon(text: 'Previous'),
          GestureSuggestionIcon(text: 'Next'),
        ],
      ),
    ),
    Positioned(
      top: mh * 0.83,
      left: Dimensions.w40,
      right: Dimensions.w16,
      child: Text(
        "View your devices' status, track real-time data, and receive alerts and recommendations.",
        style: TextStyle(color: Colors.white, fontSize: Dimensions.sp16),
      ),
    ),
    Positioned(
      bottom: -13,
      left: Dimensions.w16,
      child: Image.asset("assets/left_arrow.png", height: Dimensions.h60, width: Dimensions.w60),
    )
  ];
}
  List<Widget> buildAfterHomeTutorials(){
    return [
      //Text above highlighted target
      Positioned(
        top: topPaddingOfOverlayText,
        left: leftPaddingOfOverlayText,
        right: rightPaddingOfOverlayText,
        child: Text(
          overlayText ?? "",
          style: TextStyle(color: Colors.white, fontSize: Dimensions.sp16,),
          textAlign: identify != "fab" ? TextAlign.left : TextAlign.center,
        ),
      ),
      //Arrow image above highlighted target
      if(isNotFloatingActionButton)
        Positioned(
          bottom: -13,
          left: leftPaddingOfArrow,
          right: rightPaddingOfArrow,
          child: Image.asset(image ?? "assets/right_arrow.png", height: Dimensions.h60, width: Dimensions.w60),
        ),
    ];
  }
  return TargetFocus(
    identify: identify,
    keyTarget: keyTarget,
    shape: ShapeLightFocus.RRect,
    radius: radius ?? Dimensions.r10,
    paddingFocus: 0,
    enableTargetTab: false,
    contents: [
      TargetContent(
        align: ContentAlign.top,
        padding: EdgeInsets.zero,
        builder: (context, controller) {
          double screenHeight = MediaQuery.of(context).size.height;
          double screenWidth = MediaQuery.of(context).size.width;
          setController(controller);
          setCurrentIndex(tutorialIndex);
          return GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTapDown: onTap,
            child: SizedBox(
              height: screenHeight,
              width: screenWidth,
              child: Stack(
                clipBehavior: Clip.none,
                //for home
                  children: isHome
                      ? buildHomeTutorial()
                      : buildAfterHomeTutorials()),
            ),
          );
        },
      ),
    ],
  );
}