import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';
import 'package:flutter/material.dart';
import '../constants/dimensions.dart';

// target_focus_builder.dart

TargetFocus buildTargetFocus({
  required String identify,
  required GlobalKey keyTarget,
  required List<Widget> children,
  required void Function(TapDownDetails) onTap,
  required int tutorialIndex,
  required double mw,
  required double mh,
  required TutorialCoachMarkController? Function() getController,
  required void Function(TutorialCoachMarkController) setController,
  required void Function(int) setCurrentIndex,
  double? radius,
}) {
  return TargetFocus(
    identify: identify,
    keyTarget: keyTarget,
    shape: ShapeLightFocus.RRect,
    radius: radius??Dimensions.r10,
    paddingFocus: 0,
    contents: [
      TargetContent(
        align: ContentAlign.top,
        padding: EdgeInsets.zero,
        builder: (context, controller) {
          setController(controller);
          setCurrentIndex(tutorialIndex);
          return GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTapDown: onTap,
            child: SizedBox.fromSize(
              size: Size(mw, mh),
              child: Stack(children: children),
            ),
          );
        },
      ),
    ],
  );
}

//   TargetFocus(
// enableOverlayTab: false,
// enableTargetTab: false,
// shape: ShapeLightFocus.RRect,
// radius: Dimensions.r29,
// paddingFocus: 0,
// identify: "fab1",
// keyTarget: fabKey1,
// contents: [
// TargetContent(
// padding: EdgeInsets.zero,
// align: ContentAlign.top,
// builder: (context, controller) {
// tutorialController = controller;
// _currentTutorialIndex = 5;
// return GestureDetector(
// behavior: HitTestBehavior.translucent,
// onTapDown: onTapScreen,
// child: SizedBox.fromSize(
// size: Size(mw, mh),
// child: Stack(
// children: [
// Positioned(
// top:mh*0.82,
// left: Dimensions.w30,
// right: Dimensions.w30,
// child: Container(
//   width: Dimensions.w230,
//   height: Dimensions.h130,
//   decoration: BoxDecoration(
//     color: Colors.white,
//     borderRadius: BorderRadius.circular(Dimensions.r12),
//   ),
//   child: Column(
//     mainAxisAlignment: MainAxisAlignment.center,
//     mainAxisSize: MainAxisSize.min,
//     children: [
//       IconTextRow(icon: Icons.grid_view, text: "Add new room"),
//       SizedBox(height: Dimensions.h10,),
//       IconTextRow(icon: Icons.cast, text: "Add new device")
//     ],
//   ),
// ),
// ),
// ]
// ),
// ),
// );
// },
// ),
// ],
// ),
