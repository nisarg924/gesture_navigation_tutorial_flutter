import 'package:flutter/material.dart';
import 'package:smartdry/core/constants/dimensions.dart';
import 'package:smartdry/core/storage/shared_pref_utils.dart';
import 'package:smartdry/core/widgets/custom_bottom_app_bar.dart';
import 'package:smartdry/core/widgets/custom_target_focus.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

//to be used for dialog box
import '../../core/widgets/icon_text_row.dart';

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
  //should be pages
  final List<String> _labels = ["Home", "Rooms", "Devices", "Settings"];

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

  void _initTargets() {
    double mw = MediaQuery.of(context).size.width;
    double mh = MediaQuery.of(context).size.height;
    _targets = [
      //----------------------------------first tutorial----------------------------------------------------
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
        isHome: true,
      ),
      //----------------------------------second tutorial----------------------------------------------------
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
        topPaddingOfOverlayText: Dimensions.h680,
        leftPaddingOfOverlayText: Dimensions.w40,
        rightPaddingOfOverlayText: Dimensions.w16,
        leftPaddingOfArrow: Dimensions.w78,
        rightPaddingOfArrow: Dimensions.w220,
        overlayText: "Manage rooms and their devices. Check data and adjust settings per room.",
        image: "assets/left_arrow.png",
      ),
      //----------------------------------third tutorial----------------------------------------------------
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
          overlayText: "Easily add rooms and pair new devices to your setup.",
          leftPaddingOfOverlayText: Dimensions.w30,
          rightPaddingOfOverlayText: Dimensions.w30,
          isNotFloatingActionButton: false),
      //----------------------------------fourth tutorial----------------------------------------------------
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
        overlayText: "Manage your connected devices and control settings.",
        image: "assets/right_arrow.png",
        topPaddingOfOverlayText: mh * 0.855,
        leftPaddingOfOverlayText: Dimensions.w110,
        rightPaddingOfOverlayText: Dimensions.w16,
        rightPaddingOfArrow: Dimensions.w90,
      ),
      //----------------------------------fifth tutorial----------------------------------------------------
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
        overlayText: "Adjust notifications, sync settings, and manage your profile.",
        image: "assets/right_arrow.png",
        topPaddingOfOverlayText: mh * 0.84,
        leftPaddingOfOverlayText: Dimensions.w85,
        rightPaddingOfOverlayText: Dimensions.w16,
        rightPaddingOfArrow: Dimensions.w20,
      ),
      //--------------------------------sixth tutorial-----------------------------------
      //-------------------------dialog box for add floating action button----------------------------------
      //need to do changes for this as it is is not normal text and arrow but it is a dialog box(needs extra conditions as it is second floating action button tutorial)
      // TargetFocus(
      //   enableOverlayTab: false,
      //   enableTargetTab: false,
      //   shape: ShapeLightFocus.RRect,
      //   radius: Dimensions.r29,
      //   paddingFocus: 0,
      //   identify: "fab1",
      //   keyTarget: fabKey,
      //   contents: [
      //     TargetContent(
      //       padding: EdgeInsets.zero,
      //       align: ContentAlign.top,
      //       builder: (context, controller) {
      //         tutorialController = controller;
      //         _currentTutorialIndex = 5;
      //         return GestureDetector(
      //           behavior: HitTestBehavior.translucent,
      //           onTapDown: onTapScreen,
      //           child: SizedBox.fromSize(
      //             size: Size(mw, mh),
      //             child: Stack(children: [
      //               Positioned(
      //                 top: mh * 0.82,
      //                 left: Dimensions.w30,
      //                 right: Dimensions.w30,
      //                 child: Container(
      //                   width: Dimensions.w230,
      //                   height: Dimensions.h130,
      //                   decoration: BoxDecoration(
      //                     color: Colors.white,
      //                     borderRadius: BorderRadius.circular(Dimensions.r12),
      //                   ),
      //                   child: Column(
      //                     mainAxisAlignment: MainAxisAlignment.center,
      //                     mainAxisSize: MainAxisSize.min,
      //                     children: [
      //                       IconTextRow(icon: Icons.grid_view, text: "Add new room"),
      //                       SizedBox(
      //                         height: Dimensions.h10,
      //                       ),
      //                       IconTextRow(icon: Icons.cast, text: "Add new device")
      //                     ],
      //                   ),
      //                 ),
      //               ),
      //             ]),
      //           ),
      //         );
      //       },
      //     ),
      //   ],
      // ),
    ];
  }

  Future<void> _showTutorial() async {
    await Future.delayed(const Duration(milliseconds: 300));

    _tutorial = TutorialCoachMark(
      targets: _targets,
      pulseEnable: false,
      hideSkip: true,
      onFinish: () {
        SharedPrefUtils.setIsUserFirstTimeOnHome(false);
      },
      disableBackButton: true,//use PopScope instead this
    )..show(context: context);
  }

  void onTapScreen(TapDownDetails details) {
    final screenWidth = MediaQuery.of(context).size.width;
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

  @override
  void dispose() {
    _selectedIndexNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff30BCE3),
      appBar: AppBar(
        title: const Text('SmartDry'),
        backgroundColor: const Color(0xff30BCE3),
        elevation: 0,),
      body: ValueListenableBuilder<int>(
        valueListenable: _selectedIndexNotifier,
        builder: (context, index, _) {
          return Center(
            child: Text(
              _labels[index],
              style: const TextStyle(fontSize: 30, color: Colors.white),
            ),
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
      bottomNavigationBar: ValueListenableBuilder(valueListenable: _selectedIndexNotifier, builder: (context, index, _) {
        return CustomBottomAppBar(
          currentIndex: index,
          onTap: (i) => _selectedIndexNotifier.value = i,
          itemKeys: keyCap, // pass your tutorial target keys here
        );
      },),
    );
  }
}