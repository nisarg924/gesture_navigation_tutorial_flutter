import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:smartdry/core/constants/dimensions.dart';
import 'package:smartdry/core/storage/shared_pref_utils.dart';
import 'package:smartdry/core/widgets/bottom_navbar_item.dart';
import 'package:smartdry/core/widgets/custom_target_focus.dart';
import 'package:smartdry/core/widgets/text_below_image.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ValueNotifier<int> _selectedIndexNotifier = ValueNotifier<int>(0);
  int _currentTutorialIndex = 0;
  TutorialCoachMark? _tutorial;
  TutorialCoachMarkController? tutorialController;

  late List<TargetFocus> _targets;
  List<GlobalKey> keyCap = List<GlobalKey>.generate(4, (index) => GlobalKey(debugLabel: 'key_$index'), growable: false);
  final GlobalKey fabKey = GlobalKey(debugLabel: "fab");

  @override
  void initState() {
    super.initState();
    final bool firstTime = SharedPrefUtils.getIsUserFirstTimeOnHome();
    if (firstTime) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _initTargets();
        _showTutorial();
      });
    }
  }

  void onTapScreen(TapDownDetails details) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final dx = details.globalPosition.dx;

    final isFirstStep = _currentTutorialIndex == 0;
    final isLastStep = _currentTutorialIndex == _targets.length - 1;

    if (dx < screenWidth / 2) {
      if (!isFirstStep) tutorialController?.previous();
    } else {
      if (isLastStep) {
        _tutorial?.finish();
      } else {
        tutorialController?.next();
      }
    }
  }

  void _initTargets() {
    double mw = MediaQuery.of(context).size.width;
    double mh = MediaQuery.of(context).size.height;
    _targets = [
      buildTargetFocus(
        keyTarget: keyCap[0],
        tutorialIndex: 0,
        mw: mw,
        mh: mh,
        onTap: onTapScreen,
        identify: 'home',
        getController: () => tutorialController,
        setController: (c) => tutorialController = c,
        setCurrentIndex: (i) => _currentTutorialIndex = i,
        children: [
          Positioned(
            top: mh * 0.5,
            left: Dimensions.w16,
            right: Dimensions.w16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                TextBelowImage(image: 'assets/hand_gesture.png', text: 'Previous'),
                TextBelowImage(image: 'assets/hand_gesture.png', text: 'Next'),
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
            top: mh * 0.935,
            left: Dimensions.w10,
            child: Image.asset("assets/left_arrow.png", height: Dimensions.h60, width: Dimensions.w60),
          )
        ],
      ),
      buildTargetFocus(
        keyTarget: keyCap[1],
        tutorialIndex: 1,
        mw: mw,
        mh: mh,
        onTap: onTapScreen,
        identify: "rooms",
        getController: () => tutorialController,
        setController: (c) => tutorialController = c,
        setCurrentIndex: (i) => _currentTutorialIndex = i,
        children: [
          Positioned(
            top: Dimensions.h680,
            left: Dimensions.w40,
            right: Dimensions.w16,
            child: Text(
              "Manage rooms and their devices. Check data and adjust settings per room.",
              style: TextStyle(color: Colors.white, fontSize: Dimensions.sp16),
            ),
          ),
          Positioned(
            top: mh * 0.935,
            left: Dimensions.w78,
            right: Dimensions.w220,
            child: Image.asset("assets/left_arrow.png", height: Dimensions.h60, width: Dimensions.w60),
          )
        ],
      ),
      buildTargetFocus(
        keyTarget: fabKey,
        tutorialIndex: 2,
        mw: mw,
        mh: mh,
        onTap: onTapScreen,
        identify: "fab",
        radius: Dimensions.r29,
        getController: () => tutorialController,
        setController: (c) => tutorialController = c,
        setCurrentIndex: (i) => _currentTutorialIndex = i,
        children: [
          Positioned(
            top: mh * 0.93,
            left: Dimensions.w30,
            right: Dimensions.w30,
            child: Text(
              "Easily add rooms and pair new devices to your setup.",
              style: TextStyle(color: Colors.white, fontSize: Dimensions.sp16),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
      buildTargetFocus(
        keyTarget: keyCap[2],
        tutorialIndex: 3,
        mw: mw,
        mh: mh,
        onTap: onTapScreen,
        identify: "devices",
        getController: () => tutorialController,
        setController: (c) => tutorialController = c,
        setCurrentIndex: (i) => _currentTutorialIndex = i,
        children: [
          Positioned(
            top: mh * 0.855,
            left: Dimensions.w110,
            right: Dimensions.w16,
            child: Text(
              "Manage your connected devices and control settings.",
              style: TextStyle(color: Colors.white, fontSize: Dimensions.sp16),
            ),
          ),
          Positioned(
            top: mh * 0.935,
            left: Dimensions.h220,
            right: Dimensions.w70,
            child: Image.asset("assets/right_arrow.png", height: Dimensions.h60, width: Dimensions.w60),
          )
        ],
      ),
      buildTargetFocus(
        keyTarget: keyCap[3],
        tutorialIndex: 4,
        mw: mw,
        mh: mh,
        onTap: onTapScreen,
        identify: "settings",
        getController: () => tutorialController,
        setController: (c) => tutorialController = c,
        setCurrentIndex: (i) => _currentTutorialIndex = i,
        children: [
          Positioned(
            top: mh * 0.84,
            left: Dimensions.w85,
            right: Dimensions.w16,
            child: Text(
              "Adjust notifications, sync settings, and manage your profile.",
              style: TextStyle(color: Colors.white, fontSize: Dimensions.sp16),
            ),
          ),
          Positioned(
            top: mh * 0.935,
            right: 0,
            child: Image.asset("assets/right_arrow.png", height: Dimensions.h60, width: Dimensions.w60),
          )
        ],
      ),
    ];
  }

  Future<void> _showTutorial() async {
    await Future.delayed(const Duration(milliseconds: 500));

    _tutorial = TutorialCoachMark(
      targets: _targets,
      pulseEnable: false,
      hideSkip: true,
      onFinish: () {
        SharedPrefUtils.setIsUserFirstTimeOnHome(false);
      },
      disableBackButton: true,
    )..show(context: context);
  }

  final List<IconData> _icons = [Icons.home_outlined, Icons.grid_view, Icons.cast, Icons.settings];
  final List<String> _labels = ["Home", "Rooms", "Devices", "Settings"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff30BCE3),
      appBar: AppBar(
        title: const Text('SmartDry'),
        backgroundColor: const Color(0xff30BCE3),
        elevation: 0,
      ),
      body: ValueListenableBuilder<int>(
        valueListenable: _selectedIndexNotifier,
        builder: (context, index, _) {
          return Stack(
            children: [
              Center(
                child: Text(
                  _labels[index],
                  style: const TextStyle(fontSize: 30, color: Colors.white),
                ),
              )
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        key: fabKey,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(60)),
        onPressed: () {},
        backgroundColor: Colors.teal,
        child: Image.asset(
          "assets/ic_add.png",
          height: Dimensions.h24,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: ValueListenableBuilder<int>(
        valueListenable: _selectedIndexNotifier,
        builder: (context, currentIndex, _) {
          return AnimatedBottomNavigationBar.builder(
            height: 90,
            itemCount: _icons.length,
            tabBuilder: (int index, bool isActive) {
              return Padding(
                padding: EdgeInsets.only(
                  top: Dimensions.h18,
                  bottom: Dimensions.h18,
                  left: Dimensions.w12,
                  right: Dimensions.w6,
                ),
                child: BottomNavbarItem(
                  key: keyCap[index],
                  isActive: isActive,
                  icon: _icons[index],
                  text: _labels[index],
                ),
              );
            },
            activeIndex: currentIndex,
            onTap: (index) => _selectedIndexNotifier.value = index,
            gapLocation: GapLocation.center,
            notchSmoothness: NotchSmoothness.softEdge,
            leftCornerRadius: Dimensions.r20,
            rightCornerRadius: Dimensions.r20,
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _selectedIndexNotifier.dispose();
    super.dispose();
  }
}



// class HomePage extends StatefulWidget {
//   const HomePage({super.key});
//
//   @override
//   State<HomePage> createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> {
//   int _selectedIndex = 0;
//   int _currentTutorialIndex = 0;
//   TutorialCoachMark? _tutorial;
//   TutorialCoachMarkController? tutorialController;
//   late List<TargetFocus> _targets;
//   List<GlobalKey> keyCap = List<GlobalKey>.generate(4, (index) => GlobalKey(debugLabel: 'key_$index'), growable: false);
//   final GlobalKey fabKey = GlobalKey(debugLabel: "fab");
//   final GlobalKey fabKey1 = GlobalKey(debugLabel: "fab1");
//
//   //bool isFirstFabTutorial = true;
//
//   @override
//   void initState() {
//     super.initState();
//     final bool firstTime = SharedPrefUtils.getIsUserFirstTimeOnHome();
//     if (firstTime) {
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         _initTargets();
//         _showTutorial();
//       });
//     }
//   }
//
//   void onTapScreen(TapDownDetails details) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final dx = details.globalPosition.dx;
//
//     final isFirstStep = _currentTutorialIndex == 0;
//     final isLastStep = _currentTutorialIndex == _targets.length - 1;
//
//     if (dx < screenWidth / 2) {
//       // Left side tap
//       if (!isFirstStep) {
//         tutorialController?.previous();
//       }
//     } else {
//       // Right side tap
//       if (isLastStep) {
//         _tutorial?.finish(); // Finish the tutorial
//       } else {
//         tutorialController?.next();
//       }
//     }
//   }
//
//   void _initTargets() {
//     double mw = MediaQuery.of(context).size.width;
//     double mh = MediaQuery.of(context).size.height;
//     _targets = [
//       // ------------------ First Tutorial ------------------ //
//       buildTargetFocus(
//         keyTarget: keyCap[0],
//         tutorialIndex: 0,
//         mw: mw,
//         mh: mh,
//         onTap: onTapScreen,
//         children: [
//           Positioned(
//             top: mh * 0.5,
//             left: Dimensions.w16,
//             right: Dimensions.w16,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [TextBelowImage(image: 'assets/hand_gesture.png', text: 'Previous'), TextBelowImage(image: 'assets/hand_gesture.png', text: 'Next')],
//             ),
//           ),
//           Positioned(
//             top: mh * 0.83,
//             left: Dimensions.w40,
//             right: Dimensions.w16,
//             child: Text(
//               "View your devices' status, track real-time data, and receive alerts and recommendations.",
//               style: TextStyle(color: Colors.white, fontSize: Dimensions.sp16),
//             ),
//           ),
//           Positioned(
//             top: mh * 0.935,
//             left: Dimensions.w10,
//             child: Image.asset("assets/left_arrow.png", height: Dimensions.h60, width: Dimensions.w60),
//           )
//         ],
//         identify: 'home',
//         getController: () => tutorialController,
//         setController: (c) => tutorialController = c,
//         setCurrentIndex: (i) => _currentTutorialIndex = i,
//       ),
//
//       // ------------------ Second Tutorial ------------------ //
//       buildTargetFocus(
//         keyTarget: keyCap[1],
//         tutorialIndex: 1,
//         mw: mw,
//         mh: mh,
//         onTap: onTapScreen,
//         children: [
//           Positioned(
//             top: Dimensions.h680,
//             left: Dimensions.w40,
//             right: Dimensions.w16,
//             child: Text(
//               "Manage rooms and their devices. Check data and adjust settings per room.",
//               style: TextStyle(color: Colors.white, fontSize: Dimensions.sp16),
//             ),
//           ),
//           Positioned(
//             top: mh * 0.935,
//             left: Dimensions.w78,
//             right: Dimensions.w220,
//             child: Column(
//               children: [
//                 Image.asset("assets/left_arrow.png", height: Dimensions.h60, width: Dimensions.w60),
//               ],
//             ),
//           )
//         ],
//         identify: "rooms",
//         getController: () => tutorialController,
//         setController: (c) => tutorialController = c,
//         setCurrentIndex: (i) => _currentTutorialIndex = i,
//       ),
//
//       // ------------------ Third Tutorial ------------------ //
//       buildTargetFocus(
//         keyTarget: fabKey,
//         tutorialIndex: 2,
//         mw: mw,
//         mh: mh,
//         onTap: onTapScreen,
//         children: [
//           Positioned(
//             top: mh * 0.93,
//             left: Dimensions.w30,
//             right: Dimensions.w30,
//             child: Text(
//               "Easily add rooms and pair new devices to your setup.",
//               style: TextStyle(color: Colors.white, fontSize: Dimensions.sp16),
//               textAlign: TextAlign.center,
//             ),
//           ),
//         ],
//         identify: "fab",
//         radius: Dimensions.r29,
//         getController: () => tutorialController,
//         setController: (c) => tutorialController = c,
//         setCurrentIndex: (i) => _currentTutorialIndex = i,
//       ),
//
//       // ------------------ Fourth Tutorial ------------------ //
//       buildTargetFocus(
//         keyTarget: keyCap[2],
//         tutorialIndex: 3,
//         mw: mw,
//         mh: mh,
//         onTap: onTapScreen,
//         children: [
//           Positioned(
//             top: mh * 0.855,
//             left: Dimensions.w110,
//             right: Dimensions.w16,
//             child: Text(
//               "Manage your connected devices and control settings.",
//               style: TextStyle(color: Colors.white, fontSize: Dimensions.sp16),
//             ),
//           ),
//           Positioned(
//             top: mh * 0.935,
//             left: Dimensions.h220,
//             right: Dimensions.w70,
//             child: Image.asset("assets/right_arrow.png", height: Dimensions.h60, width: Dimensions.w60),
//           )
//         ],
//         identify: "devices",
//         getController: () => tutorialController,
//         setController: (c) => tutorialController = c,
//         setCurrentIndex: (i) => _currentTutorialIndex = i,
//       ),
//
//       // ------------------ Fifth Tutorial ------------------ //
//       buildTargetFocus(
//         keyTarget: keyCap[3],
//         tutorialIndex: 4,
//         mw: mw,
//         mh: mh,
//         onTap: onTapScreen,
//         children: [
//           Positioned(
//             top: mh * 0.84,
//             left: Dimensions.w85,
//             right: Dimensions.w16,
//             child: Text(
//               "Adjust notifications, sync settings, and manage your profile.",
//               style: TextStyle(color: Colors.white, fontSize: Dimensions.sp16),
//             ),
//           ),
//           Positioned(
//             top: mh * 0.935,
//             right: 0,
//             child: Image.asset("assets/right_arrow.png", height: Dimensions.h60, width: Dimensions.w60),
//           )
//         ],
//         identify: "settings",
//         getController: () => tutorialController,
//         setController: (c) => tutorialController = c,
//         setCurrentIndex: (i) => _currentTutorialIndex = i,
//       ),
//     ];
//   }
//
//   Future<void> _showTutorial() async {
//     await Future.delayed(const Duration(milliseconds: 500));
//
//     _tutorial = TutorialCoachMark(
//       targets: _targets,
//       pulseEnable: false,
//       hideSkip: true,
//       onFinish: () {
//         SharedPrefUtils.setIsUserFirstTimeOnHome(false);
//       },
//       // this gives you the tap position so you can decide:
//       disableBackButton: true,
//     )..show(context: context);
//   }
//
//   void _onItemTapped(int index) {
//     setState(() => _selectedIndex = index);
//   }
//
//   final List<IconData> _icons = [Icons.home_outlined, Icons.grid_view, Icons.cast, Icons.settings];
//
//   final List<String> _labels = ["Home", "Rooms", "Devices", "Settings"];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xff30BCE3),
//       appBar: AppBar(
//         title: const Text('SmartDry'),
//         backgroundColor: Color(0xff30BCE3),
//         elevation: 0,
//       ),
//       body: Stack(
//         children: [
//           Center(
//             child: Text(
//               _labels[_selectedIndex],
//               style: const TextStyle(fontSize: 30, color: Colors.white),
//             ),
//           )
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         key: fabKey,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(60)),
//         onPressed: () {},
//         backgroundColor: Colors.teal,
//         child: Image.asset(
//           "assets/ic_add.png",
//           height: Dimensions.h24,
//         ),
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//       bottomNavigationBar: AnimatedBottomNavigationBar.builder(
//         height: 90,
//         itemCount: _icons.length,
//         tabBuilder: (int index, bool isActive) {
//           return Padding(
//             padding: EdgeInsets.only(top: Dimensions.h18, bottom: Dimensions.h18, left: Dimensions.w12, right: Dimensions.w6),
//             child: BottomNavbarItem(key: keyCap[index], isActive: isActive, icon: _icons[index], text: _labels[index]),
//           );
//         },
//         activeIndex: _selectedIndex,
//         onTap: _onItemTapped,
//         gapLocation: GapLocation.center,
//         notchSmoothness: NotchSmoothness.softEdge,
//         leftCornerRadius: Dimensions.r20,
//         rightCornerRadius: Dimensions.r20,
//       ),
//     );
//   }
// }
