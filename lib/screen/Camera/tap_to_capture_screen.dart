import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/screen/Home/home_screen.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class TapToCaptureScreen extends StatefulWidget {
  const TapToCaptureScreen({Key? key}) : super(key: key);

  @override
  State<TapToCaptureScreen> createState() => _TapToCaptureScreenState();
}

class _TapToCaptureScreenState extends State<TapToCaptureScreen> {
  late List<CameraDescription> _cameras;

  late CameraController _controller;

  bool isReady = false;

  void _setUpCamera() async {
    try {
      _cameras = await availableCameras();
      _controller = CameraController(
        _cameras[1],
        ResolutionPreset.medium,
      );

      await _controller.initialize();
    } on CameraException catch (_) {}
    if (!mounted) return;
    setState(() {
      isReady = true;
    });
  }

  Widget cameraPreview() {
    return AspectRatio(
        aspectRatio: _controller.value.aspectRatio,
        child: CameraPreview(_controller));
  }

  Widget getBody() {
    var size = MediaQuery.of(context).size;
    if (isReady == false ||
        _controller == null ||
        !_controller.value.isInitialized) {
      return Container(
        decoration: BoxDecoration(color: Colors.white),
        width: size.width,
        height: size.height,
        child: Center(
            child: SizedBox(
                width: 25,
                height: 25,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                ))),
      );
    }

    return SizedBox(
      width: size.width,
      height: size.height,
      child: cameraPreview(),
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _setUpCamera();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          getBody(),
          Container(
            height: Get.height,
            width: Get.width,
            decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(Images.cameraBgImage),
                    fit: BoxFit.cover)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextWidget.poppinsMediumText(
                    text: "Please align your face to the guide",
                    color: white,
                    fontSize: 14),
                SizedBox(
                  height: 55,
                ),
                InkWell(
                  onTap: (){
                    Get.to(HomeScreen());
                  },
                  child: Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                        border: Border.all(color: white, width: 3),
                        shape: BoxShape.circle),
                    alignment: Alignment.center,
                    child: Container(
                      height: 55,
                      width: 55,
                      decoration:
                          BoxDecoration(color: white, shape: BoxShape.circle),
                    ),
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                TextWidget.poppinsMediumText(
                    text: "Tap To Capture", color: white, fontSize: 16),
                SizedBox(
                  height: 50,
                ),
                RichText(
                  text: TextSpan(
                    text: "Need Help? ",
                    style: TextStyle(
                      color: white,
                      fontSize: 14,
                      fontFamily: poppinsMediumFont
                    ),
                    children: [
                      TextSpan(
                        text: "View Instructions",
                        style: TextStyle(
                          fontFamily: poppinsSemiBoldFont,
                          fontSize: 14,
                          color: appThemeColor,
                          decoration: TextDecoration.underline
                        )
                      )
                    ]
                  ),
                ),
                SizedBox(
                  height: 82,
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.only(top: 55.0,right: 25),
              child: InkWell(
                onTap: (){
                  Get.to(HomeScreen());
                },
                child: Text(
                  "SKIP",
                  style: TextStyle(
                      color: white,
                      fontSize: 16,
                      fontFamily: poppinsSemiBoldFont,
                      decoration: TextDecoration.underline
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
