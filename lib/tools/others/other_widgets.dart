import 'package:animated_shimmer/animated_shimmer.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:resize/resize.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../main.dart';
import '../engine/appengine.dart';
import '../engine/appsession.dart';
import '../managers/localization_manager.dart';

final isHoveredPrivacy = false.obs;
final isHoveredTerm = false.obs;
final isHoveredMobile = false.obs;
final isHoveredEmail = false.obs;

Widget customTextFormField(
  TextEditingController textController,
  Icon prefixIcon,
  Icon suffixIcon,
  double borderRadius,
  String hintText,
  String labelText,
  bool textEnabled,
  FocusNode focusNode,
) {
  return TextFormField(
    controller: textController,
    keyboardType: TextInputType.name,
    readOnly: false,
    decoration: InputDecoration(
      filled: true,
      fillColor: const Color.fromRGBO(255, 255, 255, 1.0),
      labelText: hintText,
      suffixIcon: GestureDetector(child: suffixIcon),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.0),
        borderSide: const BorderSide(color: Colors.grey, width: 1.0),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.0),
        borderSide: const BorderSide(color: Colors.grey, width: 1.0),
      ),
      labelStyle: const TextStyle(color: Color(0xFF424242)),
    ),
  );

  /*return TextFormField(
    controller: textController,
    enabled:textEnabled,
    focusNode: focusNode,
    style: const TextStyle(
      fontSize: 17,
      color: Colors.blue,
      fontWeight: FontWeight.w600,
    ),
    onChanged: (value) {

    },
    decoration: InputDecoration(
      focusColor: Colors.white,
      //add prefix icon
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),

      focusedBorder: OutlineInputBorder(
        borderSide:
        const BorderSide(color: Colors.blue, width: 1.0),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      fillColor: Colors.grey,
      hintText: hintText,
      //make hint text
      hintStyle: const TextStyle(
        color: Colors.grey,
        fontSize: 16,
        fontFamily: "verdana_regular",
        fontWeight: FontWeight.w400,
      ),
      //create lable
      labelText: labelText,
      //lable style
      labelStyle: const TextStyle(
        color: Colors.grey,
        fontSize: 16,
        fontFamily: "verdana_regular",
        fontWeight: FontWeight.w400,
      ),
    ),
  );*/
}

Widget customTextField(
  BuildContext context,
  TextEditingController textEditController,
  String labelText,
) {
  return Container(
    alignment: Alignment.center,
    // height: MediaQuery.of(context).size.height*0.07,
    width: MediaQuery.of(context).size.width * 0.7,
    decoration: BoxDecoration(
      color: AppSession.webThemeDic.isNotEmpty
          ? HexColor.fromHex(
              AppSession.webThemeDic['button_color'].toString(),
            ).withOpacity(0.3)
          : Colors.blue.withOpacity(0.1),
      borderRadius: BorderRadius.all(Radius.circular(10)),
      // color: Color.fromRGBO(243, 243, 243, 1),
    ),
    child: TextFormField(
      controller: textEditController,
      //keyboardType: TextInputType.emailAddress,
      validator: (val) {
        return val!.isEmpty ? 'Please enter email address' : null;
      },
      decoration: InputDecoration(
        //contentPadding: EdgeInsets.all(8),
        labelText: labelText,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          /* borderSide: const BorderSide(
              color: Colors.black,
              width: 1,
            ),*/
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          /* borderSide: const BorderSide(
              color: Colors.black,
              width: 1,
            ),*/
        ),
        labelStyle: TextStyle(
          color: Color.fromRGBO(97, 97, 97, 1),
          fontSize: MediaQuery.of(context).size.height * 0.0129,
        ),
      ),
    ),
  );
}

Widget customTextFieldWitSuffixIcon(
  BuildContext context,
  TextEditingController textEditController,
  String obscureText,
  String hints,
  icon,
) {
  return Container(
    alignment: Alignment.center,
    // height: MediaQuery.of(context).size.height*0.07,
    width: MediaQuery.of(context).size.width,
    color: HexColor.fromHex(
      AppSession.webThemeDic['button_color'].toString(),
    ).withOpacity(0.2),
    child: TextFormField(
      //style: TextStyle(color: Colors.red),
      controller: textEditController,
      //keyboardType: TextInputType.emailAddress,
      readOnly: true,
      style: TextStyle(fontSize: 20),
      validator: (val) {
        return val!.isEmpty ? 'Please set location' : null;
      },
      onChanged: (value) {},
      onTap: () {},
      decoration: InputDecoration(
        contentPadding: EdgeInsets.all(8),
        isDense: true,
        hintText: hints,
        hintStyle: TextStyle(color: Colors.grey),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(color: Color(0xFF00A5A5), width: 0.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(color: Color(0xFF000000), width: 0.5),
        ),
        suffixIcon: icon,
      ),
    ),
  );
}

Widget customAppBarWithBackButtonAndRightButton1(
  BuildContext context,
  leftSideButton,
  String title,
  GestureDetector rightSideButton,
) {
  return Container(
    height: MediaQuery.of(context).size.height * 0.1,
    width: MediaQuery.of(context).size.width,
    decoration: BoxDecoration(
      color: Colors.white,
      boxShadow: [
        BoxShadow(
            color: HexColor.fromHex(
          AppSession.webThemeDic['button_color'].toString(),),
            blurRadius: 12,
            spreadRadius: .01,
          offset: Offset(0, 2),
        ),
      ],
    ),
    child: Padding(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).size.height * 0.015,
        left: MediaQuery.of(context).size.width * 0.03,
        right: MediaQuery.of(context).size.width * 0.03,
        bottom: MediaQuery.of(context).size.height * 0.015,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          leftSideButton,
          Padding(
            padding: EdgeInsets.only(
              right: MediaQuery.of(context).size.width * 0.1,
            ),
            child: Text(
              title,
              style: TextStyle(
                fontSize: 25,
                color: HexColor.fromHex(
                  AppSession.webThemeDic['button_color'].toString(),
                ),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          rightSideButton,
        ],
      ),
    ),
  );
}

Widget customAppBarWithBackButtonAndRightButton(
    BuildContext context,
    leftSideButton,
    SizedBox sizebox,
    SizedBox rightSideButton,
    ) {
  return Container(
    height: MediaQuery.of(context).size.height * 0.1,
    width: MediaQuery.of(context).size.width,
    decoration: BoxDecoration(
      color: HexColor.fromHex(
        AppSession.webNewThemeDic['button_color'].toString(),
      ).withOpacity(0.9),
      // boxShadow: [
      //   BoxShadow(
      //     color: HexColor.fromHex(
      //       AppSession.webNewThemeDic['button_color'].toString(),
      //     ),
      //     blurRadius: 12,
      //     spreadRadius: .01,
      //     offset: Offset(0, 2),
      //   ),
      // ],
    ),
    child: Padding(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).size.height * 0.015,
        left: MediaQuery.of(context).size.width * 0.03,
        right: MediaQuery.of(context).size.width * 0.03,
        bottom: MediaQuery.of(context).size.height * 0.015,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [leftSideButton, sizebox, rightSideButton],
      ),
    ),
  );
}

PreferredSizeWidget customAppBarWithBackButtonAndTitle(
  BuildContext context,
  String title, {
  VoidCallback? onBackPressed,
}) {
  return AppBar(
    backgroundColor: HexColor.fromHex(
      AppSession.webThemeDic['button_color'].toString(),
    ),
    automaticallyImplyLeading: false,
    elevation: 8,
    shadowColor: Colors.grey,
    toolbarHeight: 75,
    leading: IconButton(
      icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
      onPressed: onBackPressed ?? () => Navigator.pop(context),
    ),
    title: Text(
      title,
      style: const TextStyle(
        fontSize: 25,
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    ),
    centerTitle: true,
  );
}

Widget customTextFieldForDisplayName(
  BuildContext context,
  TextEditingController textEditController,
  String labelText,
) {
  return Container(
    alignment: Alignment.center,
    height: MediaQuery.of(context).size.height * 0.07,
    width: MediaQuery.of(context).size.width * 0.86,
    decoration: const BoxDecoration(
      borderRadius: BorderRadius.all(Radius.circular(10)),
      color: Color.fromRGBO(243, 243, 243, 1),
    ),

    child: TextFormField(
      controller: textEditController,
      maxLength: 15,
      //keyboardType: TextInputType.emailAddress,
      validator: (val) {
        return val!.isEmpty ? 'Please enter email address' : null;
      },
      decoration: InputDecoration(
        //contentPadding: EdgeInsets.all(8),
        counterText: '',
        labelText: labelText,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          /* borderSide: const BorderSide(
              color: Colors.black,
              width: 1,
            ),*/
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          /* borderSide: const BorderSide(
              color: Colors.black,
              width: 1,
            ),*/
        ),
        labelStyle: TextStyle(
          color: Color.fromRGBO(97, 97, 97, 1),
          fontSize: MediaQuery.of(context).size.height * 0.0129,
        ),
      ),
    ),
  );
}

Widget customAppBarWithBackButton(BuildContext context, String title) {
  return Container(
    height: MediaQuery.of(context).size.height * 0.09,
    width: MediaQuery.of(context).size.width,
    decoration: BoxDecoration(
      color: HexColor.fromHex(AppSession.webThemeDic['button_color'].toString(),),
      boxShadow: [
        BoxShadow(color: Colors.grey, blurRadius: 8, spreadRadius: 1),
      ],
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.03,
          ),
          child: GestureDetector(
            onTap: () {
              Get.back();
            },
            child: Padding(
              padding:  EdgeInsets.only(left: 18.0),
              child: Icon(Icons.arrow_back_ios, color: Colors.white),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
            right: MediaQuery.of(context).size.width * 0.0,
          ),
          child: Text(
            title,
            style: TextStyle(fontSize: 26, color: Colors.white),
          ),
        ),
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.04,
          width: MediaQuery.of(context).size.height * 0.04,
        ),
      ],
    ),
  );
}

Widget customTextFormFieldPassword(
    BuildContext context,
    TextEditingController textEditController,
    var obscureText,
    TextButton suffixIcon,
    String labelText,
    bool error,
    ) {
  return Container(
    alignment: Alignment.center,
    width: MediaQuery.of(context).size.width * 0.7,
    height: 55,
    decoration: BoxDecoration(
      color: error ? Colors.red.withOpacity(0.1) : Colors.grey.withOpacity(0.1),
      borderRadius: BorderRadius.all(Radius.circular(10)),
      // color: Color.fromRGBO(243, 243, 243, 1),
    ),
    child: TextFormField(
      style: TextStyle(fontSize: 18),
      controller: textEditController,
      obscureText: obscureText,
      validator: (val) {
        return val!.isEmpty ? 'Please enter password' : null;
      },
      decoration: InputDecoration(
        // labelText: labelText,
        suffixIcon: suffixIcon,
        hint: Text(error ? "Invalid URL" : labelText),
        hintStyle: TextStyle(color: error ? Colors.red : Colors.black),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: error ? Colors.red : Colors.white,
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: error ? Colors.red : Colors.white,
            width: 1,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.red, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.red, width: 1),
        ),

        labelStyle: TextStyle(
          color: const Color.fromRGBO(97, 97, 97, 1),
          fontSize: 12.8,
        ),
      ),
    ),
  );
}

alertDialogWithToButton(
  BuildContext context,
  String title,
  String description,
  String buttonActiveTitle,
  String buttonCancelTitle,
  Function(String buttonTitle) buttonActiveTap,
  Function(String buttonTitle) buttonCancelTap,
) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        color: Colors.black26,
        child: Dialog(
          elevation: 1,
          backgroundColor: const Color(0xffffffff),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(left: 30.0, right: 30),
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(left: 25.0, right: 25),
                child: Text(description, textAlign: TextAlign.center),
              ),
              const SizedBox(height: 20),
              const Divider(height: 1),
              Row(
                children: [
                  const Spacer(),
                  SizedBox(
                    height: 50,
                    width: MediaQuery.of(context).size.width / 2 - 50,
                    child: InkWell(
                      highlightColor: Colors.grey[200],
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(15.0),
                      ),
                      onTap: () {
                        Navigator.of(context).pop();
                        buttonActiveTap(buttonActiveTitle);
                      },
                      child: Center(
                        child: Text(
                          buttonActiveTitle,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 18.0,
                            color: Theme.of(context).primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Container(height: 50, width: 1.0, color: Colors.grey[200]),
                  const Spacer(),
                  SizedBox(
                    height: 50,
                    width: MediaQuery.of(context).size.width / 2 - 50,
                    child: InkWell(
                      borderRadius: const BorderRadius.only(
                        bottomRight: Radius.circular(15.0),
                      ),
                      highlightColor: Colors.grey[200],
                      onTap: () {
                        Navigator.of(context).pop();
                        buttonCancelTap(buttonCancelTitle);
                      },
                      child: Center(
                        child: Text(
                          buttonCancelTitle,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16.0,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}

Widget customAppBar(BuildContext context, String title) {
  return SizedBox(
    height: 84,
    width: MediaQuery.of(context).size.width,
    child: Padding(
      padding: const EdgeInsets.only(top: 1),
      child: Center(
        child: Text(
          title,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: HexColor.fromHex(
              AppSession.webThemeDic['button_color'].toString(),
            ),
          ),
        ),
      ),
    ),
  );
}

Widget customAppBarBasedOnProject(BuildContext context, String title) {
  return SizedBox(
    height: 70,
    width: MediaQuery.of(context).size.width,
    child: Padding(
      padding: const EdgeInsets.only(top: 40, left: 20),
      child: Text(
        title,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
    ),
  );
}

Widget customAppbarWithLeftMenuBar(
  GlobalKey<ScaffoldState> scaffoldKey,
  BuildContext context,
  String title,
) {
  return Container(
    height: 12.vh,
    width: 100.vw,
    color: MyApp.appEngine.themeController.getCurrentTheme().primaryColorDark,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 5.vw),
          child: GestureDetector(
            onTap: () {
              if (kDebugMode) {
                print("click on Setting Button");
              }
              scaffoldKey.currentState?.openDrawer();
            },
            child: drawerButtonLeft(context),
          ),
        ),
        Text(
          title,
          style: TextStyle(
            fontSize: 18.sp,
            color: MyApp.appEngine.themeController
                .getCurrentTheme()
                .highlightColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        Padding(
          padding: EdgeInsets.only(left: 5.vw),
          child: SizedBox(height: 6.vh, width: 6.vh),
        ),
      ],
    ),
  );
}

Widget customAppbarWithRightMenuBar(
  GlobalKey<ScaffoldState> scaffoldKey,
  BuildContext context,
  String title,
) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Padding(
        padding: EdgeInsets.only(left: 5.vw),
        child: SizedBox(height: 6.vh, width: 6.vh),
      ),
      Text(
        title,
        style: TextStyle(
          fontSize: 18.sp,
          color: Color(0xFF04123E),
          fontWeight: FontWeight.bold,
        ),
      ),
      Padding(
        padding: EdgeInsets.only(right: 5.vw),
        child: GestureDetector(
          onTap: () {
            if (kDebugMode) {
              print("click on Setting Button");
            }
            scaffoldKey.currentState?.openEndDrawer();
          },
          child: drawerRightSideButtonWhiteBg(context),
        ),
      ),
    ],
  );
}

Widget roundProfileContainer(Widget inputWidget) {
  return Padding(
    padding: const EdgeInsets.only(left: 8.0, right: 8.0),
    child: Container(
      height: 50,
      width: 50,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: const BorderRadius.all(
          Radius.circular(25.0), //                 <--- border radius here
        ),
      ),
      child: inputWidget,
    ),
  );
}

languageMenuActionSheet(
  BuildContext buildContext,
  LocalizationController localizationController,
) {
  showModalBottomSheet(
    context: buildContext,
    isScrollControlled: false,
    backgroundColor: Colors.transparent,
    builder: (BuildContext context) => StatefulBuilder(
      builder: (context, state) => Container(
        constraints: BoxConstraints(
          minHeight: 100,
          minWidth: double.infinity,
          maxHeight: MediaQuery.of(context).size.height * 0.21,
        ),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15.0),
            topRight: Radius.circular(15.0),
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 10),
            const Text(
              "Choose Language",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 10),
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
                localizationController.setLanguage(
                  Locale(
                    MyApp
                        .appEngine
                        .localizationController
                        .languagesArray[0]
                        .languageCode,
                    MyApp
                        .appEngine
                        .localizationController
                        .languagesArray[0]
                        .countryCode,
                  ),
                );
              },
              child: Text(
                MyApp
                    .appEngine
                    .localizationController
                    .languagesArray[0]
                    .languageName,
                style: const TextStyle(fontSize: 17, color: Colors.black),
              ),
            ),
            const SizedBox(height: 10),
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
                localizationController.setLanguage(
                  Locale(
                    MyApp
                        .appEngine
                        .localizationController
                        .languagesArray[1]
                        .languageCode,
                    MyApp
                        .appEngine
                        .localizationController
                        .languagesArray[1]
                        .countryCode,
                  ),
                );
              },
              child: Text(
                MyApp
                    .appEngine
                    .localizationController
                    .languagesArray[1]
                    .languageName,
                style: const TextStyle(fontSize: 17, color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget poweredByKleo(BuildContext context) {
  return Align(
    alignment: Alignment.bottomCenter,
    child: Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset("assets/images/kleo.png", height: 75, width: 140),
          Text(
            "Powered By Kleo",
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w400,
              color: Colors.black,
            ),
          ),
        ],
      ),
    ),
  );
}

Widget textFormFieldNormal(
  TextEditingController textController,
  double borderRadius,
  String hintText,
  String labelText,
  bool textEnabled,
  FocusNode focusNode,
) {
  return TextFormField(
    controller: textController,
    keyboardType: TextInputType.name,
    readOnly: false,
    decoration: InputDecoration(
      filled: true,
      fillColor: const Color.fromRGBO(255, 255, 255, 1.0),
      labelText: hintText,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15.0),
        borderSide: const BorderSide(
          color: Color.fromRGBO(4, 18, 62, 1),
          width: 2.0,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15.0),
        borderSide: const BorderSide(color: Colors.grey, width: 1.0),
      ),
      labelStyle: const TextStyle(color: Color(0xFF424242)),
    ),
  );

  /*return TextFormField(
    controller: textController,
    enabled:textEnabled,
    focusNode: focusNode,
    style: const TextStyle(
      fontSize: 17,
      color: Colors.blue,
      fontWeight: FontWeight.w600,
    ),
    onChanged: (value) {

    },
    decoration: InputDecoration(
      focusColor: Colors.white,
      //add prefix icon
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),

      focusedBorder: OutlineInputBorder(
        borderSide:
        const BorderSide(color: Colors.blue, width: 1.0),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      fillColor: Colors.grey,
      hintText: hintText,
      //make hint text
      hintStyle: const TextStyle(
        color: Colors.grey,
        fontSize: 16,
        fontFamily: "verdana_regular",
        fontWeight: FontWeight.w400,
      ),
      //create lable
      labelText: labelText,
      //lable style
      labelStyle: const TextStyle(
        color: Colors.grey,
        fontSize: 16,
        fontFamily: "verdana_regular",
        fontWeight: FontWeight.w400,
      ),
    ),
  );*/
}

Widget textFormFieldPrefixIcon(
  TextEditingController textController,
  Icon prefixIcon,
  double borderRadius,
  String hintText,
  String labelText,
  bool textEnabled,
  FocusNode focusNode,
) {
  return TextFormField(
    style: TextStyle(
      color: MyApp.appEngine.themeController.getCurrentTheme().focusColor,
    ),
    maxLength: labelText == "emailId" ? null : 30,
    controller: textController,
    keyboardType: labelText == "emailId"
        ? TextInputType.emailAddress
        : TextInputType.name,
    readOnly: false,
    decoration: InputDecoration(
      filled: true,
      fillColor: MyApp.appEngine.themeController
          .getCurrentTheme()
          .scaffoldBackgroundColor,
      labelText: hintText,
      counterStyle: TextStyle(
        color: MyApp.appEngine.themeController.getCurrentTheme().focusColor,
      ),
      prefixIcon: GestureDetector(child: prefixIcon),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15.0),
        borderSide: BorderSide(
          color: MyApp.appEngine.themeController
              .getCurrentTheme()
              .indicatorColor,
          width: 2.0,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15.0),
        borderSide: BorderSide(
          color: MyApp.appEngine.themeController
              .getCurrentTheme()
              .disabledColor
              .withOpacity(0.8),
          width: 1.0,
        ),
      ),
      labelStyle: TextStyle(
        color: MyApp.appEngine.themeController.getCurrentTheme().focusColor,
      ),
    ),
  );

  /*return TextFormField(
    controller: textController,
    enabled:textEnabled,
    focusNode: focusNode,
    style: const TextStyle(
      fontSize: 17,
      color: Colors.blue,
      fontWeight: FontWeight.w600,
    ),
    onChanged: (value) {

    },
    decoration: InputDecoration(
      focusColor: Colors.white,
      //add prefix icon
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),

      focusedBorder: OutlineInputBorder(
        borderSide:
        const BorderSide(color: Colors.blue, width: 1.0),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      fillColor: Colors.grey,
      hintText: hintText,
      //make hint text
      hintStyle: const TextStyle(
        color: Colors.grey,
        fontSize: 16,
        fontFamily: "verdana_regular",
        fontWeight: FontWeight.w400,
      ),
      //create lable
      labelText: labelText,
      //lable style
      labelStyle: const TextStyle(
        color: Colors.grey,
        fontSize: 16,
        fontFamily: "verdana_regular",
        fontWeight: FontWeight.w400,
      ),
    ),
  );*/
}

Widget textFormFieldPrefixIconAndSufficIcon(
  BuildContext context,
  TextEditingController textController,
  Icon prefixIcon,
  Icon suffixIcon,
  double borderRadius,
  String hintText,
  String labelText,
  bool textEnabled,
  FocusNode focusNode,
) {
  return TextFormField(
    style: TextStyle(
      color: MyApp.appEngine.themeController.getCurrentTheme().focusColor,
    ),
    controller: textController,
    keyboardType: TextInputType.emailAddress,
    readOnly: false,
    decoration: InputDecoration(
      filled: true,
      fillColor: MyApp.appEngine.themeController
          .getCurrentTheme()
          .scaffoldBackgroundColor,
      labelText: hintText,
      prefixIcon: GestureDetector(child: prefixIcon),
      suffixIcon: GestureDetector(
        onTap: () {
          //loginViewController.isVisiblePassword.value = ! loginViewController.isVisiblePassword.value;
        },
        child: suffixIcon,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15.0),
        borderSide: BorderSide(
          color: MyApp.appEngine.themeController
              .getCurrentTheme()
              .indicatorColor,
          width: 2.0,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15.0),
        borderSide: BorderSide(
          color: MyApp.appEngine.themeController
              .getCurrentTheme()
              .disabledColor,
          width: 1.0,
        ),
      ),
      labelStyle: TextStyle(
        color: MyApp.appEngine.themeController.getCurrentTheme().focusColor,
      ),
    ),
  );

  /*return TextFormField(
    controller: textController,
    enabled:textEnabled,
    focusNode: focusNode,
    style: const TextStyle(
      fontSize: 17,
      color: Colors.blue,
      fontWeight: FontWeight.w600,
    ),
    onChanged: (value) {

    },
    decoration: InputDecoration(
      focusColor: Colors.white,
      //add prefix icon
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),

      focusedBorder: OutlineInputBorder(
        borderSide:
        const BorderSide(color: Colors.blue, width: 1.0),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      fillColor: Colors.grey,
      hintText: hintText,
      //make hint text
      hintStyle: const TextStyle(
        color: Colors.grey,
        fontSize: 16,
        fontFamily: "verdana_regular",
        fontWeight: FontWeight.w400,
      ),
      //create lable
      labelText: labelText,
      //lable style
      labelStyle: const TextStyle(
        color: Colors.grey,
        fontSize: 16,
        fontFamily: "verdana_regular",
        fontWeight: FontWeight.w400,
      ),
    ),
  );*/
}

Widget primaryButton(BuildContext context, String title) {
  return Container(
    height: 6.vh,
    width: 100.vw,
    margin: EdgeInsets.only(left: 10.vw, right: 10.vw),
    decoration: BoxDecoration(
      color: MyApp.appEngine.themeController.getCurrentTheme().indicatorColor,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Center(
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: MyApp.appEngine.themeController
              .getCurrentTheme()
              .highlightColor,
          fontSize: 20,
          fontFamily: 'Poppins',
        ),
      ),
    ),
  );
}

Widget primaryDisableButton(BuildContext context, String title) {
  return Container(
    height: 6.vh,
    width: 100.vw,
    margin: EdgeInsets.only(left: 10.vw, right: 10.vw),
    decoration: BoxDecoration(
      color: MyApp.appEngine.themeController.getCurrentTheme().disabledColor,
      borderRadius: BorderRadius.circular(15),
    ),

    child: Center(
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: MyApp.appEngine.themeController
              .getCurrentTheme()
              .highlightColor,
          fontSize: 20,
        ),
      ),
    ),
  );
}

Widget drawerButtonLeft(BuildContext context) {
  return SizedBox(
    height: 6.vh,
    width: 6.vh,
    child: Icon(
      Icons.list,
      color: MyApp.appEngine.themeController.getCurrentTheme().highlightColor,
      size: 40.sp,
    ),
  );
}

Widget drawerRightSideButtonWhiteBg(BuildContext context) {
  return Container(
    height: 6.vh,
    width: 6.vh,
    decoration: BoxDecoration(
      color: Color(0xFFFFFFFF),
      borderRadius: BorderRadius.circular(15),
      boxShadow: [
        BoxShadow(
          offset: Offset(0, 10),
          color: Color(0xFF000000).withOpacity(0.15),
          spreadRadius: 1,
          blurRadius: 10,
        ),
      ],
    ),
    child: Padding(
      padding: const EdgeInsets.all(14.0),
      child: SvgPicture.asset(
        'assets/svg/listIcon.svg',
        semanticsLabel: 'My SVG Image',
      ),
    ),
  );
}

Widget backButtonWhiteBg(BuildContext context) {
  return Container(
    height: 6.vh,
    width: 6.vh,
    decoration: BoxDecoration(
      color: Color(0xFFFFFFFF),
      borderRadius: BorderRadius.circular(15),
      boxShadow: [
        BoxShadow(
          offset: Offset(0, 10),
          color: Color(0xFF000000).withOpacity(0.15),
          spreadRadius: 2,
          blurRadius: 20,
        ),
      ],
    ),
    child: Padding(
      padding: const EdgeInsets.all(14.0),
      child: SvgPicture.asset(
        'assets/svg/chevron-left.svg',
        semanticsLabel: 'My SVG Image',
      ),
    ),
  );
}

Widget locationPickButton(BuildContext context, String locationName) {
  return Container(
    height: 6.vh,
    decoration: BoxDecoration(
      color: Color(0xFFFFFFFF),
      borderRadius: BorderRadius.circular(15),
      boxShadow: [
        BoxShadow(
          offset: Offset(0, 10),
          color: Color(0xFF000000).withOpacity(0.15),
          spreadRadius: 2,
          blurRadius: 20,
        ),
      ],
    ),
    child: Padding(
      padding: const EdgeInsets.all(10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset(
            'assets/svg/location.svg',
            semanticsLabel: 'My SVG Image',
          ),
          Padding(
            padding: const EdgeInsets.only(left: 4.0),
            child: Text(
              locationName,
              style: TextStyle(
                fontFamily: 'Poppins',
                color: Color.fromRGBO(56, 56, 56, 1),
                fontSize: 12.sp,
              ),
            ),
          ),
          const Icon(
            Icons.arrow_drop_down_outlined,
            size: 28,
            color: Color.fromRGBO(119, 119, 119, 1),
          ),
        ],
      ),
    ),
  );
}

Widget availableStatus(BuildContext context, String availableStatus) {
  return Container(
    height: 4.vh,
    decoration: BoxDecoration(
      color: Color(0xFFFFFFFF),
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: Color.fromRGBO(126, 211, 34, 1)),
    ),
    child: Padding(
      padding: const EdgeInsets.all(10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            Icons.circle,
            size: 10.sp,
            color: Color.fromRGBO(126, 211, 34, 1),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 4.0),
            child: Text(
              availableStatus,
              style: TextStyle(
                fontFamily: 'Poppins',
                color: Color.fromRGBO(126, 211, 34, 1),
                fontSize: 8.sp,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

/// OTP Text field
Widget oTpTextFieldBgWhite(
  BuildContext context,
  TextEditingController textEditController,
) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
    ),
    width: 5.vh,
    height: 5.vh,
    child: TextFormField(
      autofocus: true,
      keyboardType: TextInputType.number,
      maxLength: 1,
      textAlign: TextAlign.center,
      onChanged: (value) {},
      style: TextStyle(fontSize: 12.h),
      controller: textEditController,
      validator: (val) {
        return val!.isEmpty ? "message" : null;
      },
      decoration: InputDecoration(
        counterText: "",
        hintText: '0',
        hintStyle: TextStyle(color: Colors.grey.shade400),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: const BorderSide(
            color: Color.fromRGBO(251, 56, 30, 1),
            width: 2.0,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(color: Colors.grey.shade400, width: 1.0),
        ),
      ),
    ),
  );
}

// OTP For Forgot Password
/// OTP Text field
Widget oTpTextFieldBgWhiteForgotPassword(
  BuildContext context,
  TextEditingController textEditController,
) {
  return Container(
    decoration: BoxDecoration(
      color: MyApp.appEngine.themeController
          .getCurrentTheme()
          .scaffoldBackgroundColor,
      borderRadius: BorderRadius.circular(15),
    ),
    width: 5.vh,
    height: 5.vh,
    child: TextFormField(
      textAlignVertical: TextAlignVertical.center,
      autofocus: true,
      keyboardType: TextInputType.number,
      maxLength: 1,
      textAlign: TextAlign.center,
      onChanged: (value) {},
      style: TextStyle(
        fontSize: 12.h,
        color: MyApp.appEngine.themeController.getCurrentTheme().focusColor,
      ),
      controller: textEditController,
      validator: (val) {
        return val!.isEmpty ? "message" : null;
      },
      decoration: InputDecoration(
        isDense: true,
        counterText: "",
        hintText: '0',
        hintStyle: TextStyle(
          color: MyApp.appEngine.themeController
              .getCurrentTheme()
              .disabledColor,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(
            color: MyApp.appEngine.themeController
                .getCurrentTheme()
                .indicatorColor,
            width: 2.0,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(
            color: MyApp.appEngine.themeController
                .getCurrentTheme()
                .disabledColor,
            width: 1.0,
          ),
        ),
      ),
    ),
  );
}

// Forgot Password Text Field
Widget forgotPasswordTextFieldBgWhite(
  BuildContext context,
  TextEditingController textEditController,
) {
  return Container(
    decoration: BoxDecoration(
      color: MyApp.appEngine.themeController
          .getCurrentTheme()
          .primaryColorLight,
      borderRadius: BorderRadius.circular(15),
    ),
    width: 70.vw,
    height: 8.vh,
    child: TextFormField(
      textAlignVertical: TextAlignVertical.center,
      obscureText: false,
      autofocus: true,
      maxLength: 55,
      textAlign: TextAlign.left,
      onChanged: (value) {},
      style: TextStyle(
        fontSize: 12.sp,
        color: MyApp.appEngine.themeController.getCurrentTheme().focusColor,
      ),
      controller: textEditController,
      validator: (val) {
        return val!.isEmpty ? "message" : null;
      },
      decoration: InputDecoration(
        isDense: true,
        counterText: "",
        hintText: '0',
        hintStyle: TextStyle(
          color: MyApp.appEngine.themeController
              .getCurrentTheme()
              .highlightColor,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(
            color: MyApp.appEngine.themeController
                .getCurrentTheme()
                .indicatorColor,
            width: 2.0,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(
            color: MyApp.appEngine.themeController
                .getCurrentTheme()
                .disabledColor
                .withOpacity(0.4),
            width: 1.0,
          ),
        ),
      ),
    ),
  );
}

Widget settingTitle(BuildContext context, String settingTitle) {
  return Text(
    settingTitle,
    style: TextStyle(
      fontSize: 14.sp,
      fontFamily: 'Poppins',
      color: Color.fromRGBO(151, 151, 151, 1),
    ),
  );
}

Widget settingServerUI(BuildContext, String settingValue) {
  return Container(
    alignment: Alignment.centerLeft,
    margin: EdgeInsets.only(top: 1.vh, bottom: 1.vh),
    height: 5.vh,
    width: 100.vw,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      color: const Color.fromRGBO(250, 250, 252, 1),
      border: Border.all(color: const Color.fromRGBO(232, 232, 232, 1)),
      // gradient: boxGradient,
    ),
    child: Padding(
      padding: const EdgeInsets.only(left: 10.0),
      child: Text(
        settingValue,
        style: TextStyle(
          fontSize: 13.sp,
          color: settingValue.toString() == "Failed"
              ? Colors.red
              : const Color.fromRGBO(125, 125, 125, 1),
          fontFamily: 'Poppins',
        ),
      ),
    ),
  );
}

Widget appBarWithBackButtonAndTitle(BuildContext context, String appBarTitle) {
  return Container(
    margin: EdgeInsets.only(left: 5.vw),
    height: 8.vh,
    width: 100.vw,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            print("click on Setting Button");
            Get.back();
          },
          child: backButtonWhiteBg(context),
        ),
        Padding(
          padding: EdgeInsets.only(left: 15.vw),
          child: Text(
            appBarTitle,
            style: TextStyle(fontFamily: 'Poppins', fontSize: 14.sp),
          ),
        ),
      ],
    ),
  );
}

Widget appBarWithSideMenuButton(
  BuildContext context,
  GlobalKey<ScaffoldState> scaffoldKey,
) {
  return Container(
    margin: EdgeInsets.only(left: 5.vw),
    height: 8.vh,
    width: 100.vw,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 15.0),
          child: GestureDetector(
            onTap: () {
              if (kDebugMode) {
                print("click on Setting Button");
              }
              scaffoldKey.currentState?.openDrawer();
            },
            child: drawerButtonLeft(context),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 10.0),
          child: GestureDetector(
            onTap: () {
              print("click on Location");
            },
            child: locationPickButton(context, "Riyadh,Saudi"),
          ),
        ),
        Spacer(),
        Padding(
          padding: EdgeInsets.only(right: 4.vw),
          child: availableStatus(context, "Available"),
        ),
      ],
    ),
  );
}

Widget reportBtnDashboard(BuildContext context, String btnTitle) {
  return Container(
    margin: EdgeInsets.only(left: 5.vw),
    height: 6.vh,
    width: 42.vw,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      boxShadow: [
        BoxShadow(
          offset: Offset(0, 10),
          color: Color(0xFF000000).withOpacity(0.15),
          spreadRadius: 1,
          blurRadius: 10,
        ),
      ],
    ),
    child: Row(
      children: [
        Padding(
          padding: EdgeInsets.all(3.vw),
          /* child: SvgPicture.asset(
            AssetsSvg.reportIconDashboardSvg,
            semanticsLabel: 'My SVG Image',
          ),*/
        ),
        SizedBox(
          width: 24.vw,
          child: Center(
            child: Text(
              btnTitle,
              style: TextStyle(
                fontSize: 14.sp,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget adminBtnDashboard(BuildContext context, String btnTitle) {
  return Container(
    margin: EdgeInsets.only(right: 5.vw),
    height: 6.vh,
    width: 42.vw,
    decoration: BoxDecoration(
      color: Color.fromRGBO(4, 18, 62, 1),
      borderRadius: BorderRadius.circular(10),
      boxShadow: [
        BoxShadow(
          offset: Offset(0, 10),
          color: Color(0xFF000000).withOpacity(0.15),
          spreadRadius: 1,
          blurRadius: 10,
        ),
      ],
    ),
    child: Row(
      children: [
        SizedBox(
          width: 24.vw,
          child: Center(
            child: Text(
              btnTitle,
              style: TextStyle(
                fontSize: 14.sp,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

//Shimmer List Adapter Widget
Widget listShimmerAdapter(BuildContext context, int index) {
  return Container(
    margin: EdgeInsets.only(left: 3.vw, top: 1.vh, right: 3.vw),
    child: Column(
      children: [
        Row(
          children: [
            AnimatedShimmer(
              width: 5.vh,
              height: 5.vh,
              borderRadius: const BorderRadius.all(Radius.circular(16)),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 2.vw, right: 2.vw),
                  child: AnimatedShimmer(
                    width: 60.vw,
                    height: 2.vh,
                    borderRadius: const BorderRadius.all(Radius.circular(20)),
                  ),
                ),
                SizedBox(height: 1.vh),
                Padding(
                  padding: EdgeInsets.only(left: 2.vw, right: 2.vw),
                  child: Row(
                    children: [
                      AnimatedShimmer(
                        width: 20.vw,
                        height: 1.vh,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(16),
                        ),
                      ),
                      SizedBox(width: 4.vw),
                      AnimatedShimmer(
                        width: 40.vw,
                        height: 1.vh,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(16),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Spacer(),
            AnimatedShimmer(
              width: 2.vh,
              height: 2.vh,
              borderRadius: const BorderRadius.all(Radius.circular(16)),
            ),
          ],
        ),
      ],
    ),
  );
}

Widget listSingleRowShimmerAdapter(BuildContext context, int index) {
  return Container(
    height: 6.vh,
    margin: EdgeInsets.only(left: 4.vw, top: 1.vh, right: 4.vw),
    child: Column(
      children: [
        Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 2.vw, right: 2.vw),
                  child: AnimatedShimmer(
                    width: 80.vw,
                    height: 2.vh,
                    borderRadius: const BorderRadius.all(Radius.circular(16)),
                  ),
                ),
              ],
            ),
            const Spacer(),
            AnimatedShimmer(
              width: 2.vh,
              height: 2.vh,
              borderRadius: const BorderRadius.all(Radius.circular(16)),
            ),
          ],
        ),
      ],
    ),
  );
}

Widget profilePicDisplay(BuildContext context, String imagePath, double size) {
  return Container(
    height: size.vh,
    width: size.vh,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(50),
      border: Border.all(color: const Color.fromRGBO(232, 232, 232, 1)),
    ),
    child: Padding(
      padding: EdgeInsets.all(0.5.vw),
      child: ClipOval(
        child: Image.network(
          imagePath,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            // Handle the error case (e.g., 403, 404)
            return Center(
              child: CircularProgressIndicator(
                color: MyApp.appEngine.themeController
                    .getCurrentTheme()
                    .secondaryHeaderColor,
              ),
            );
          },
        ),
      ),
    ),
  );
}

Widget buttonLoadingCommon(BuildContext context) {
  return SizedBox(
    width: 100.vw,
    height: 6.vh,
    child: Stack(
      children: [
        Container(
          height: 6.vh,
          width: 100.vw,
          margin: EdgeInsets.only(left: 10.vw, right: 10.vw),
          decoration: BoxDecoration(
            color: MyApp.appEngine.themeController
                .getCurrentTheme()
                .indicatorColor
                .withOpacity(0.8),
            borderRadius: BorderRadius.circular(15),
          ), // Center the loader
          child: const Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(
                Colors.white,
              ), // White loader for contrast
            ),
          ),
        ),
      ],
    ),
  );
}
Future mobileDetailContainer(BuildContext context) {
  return showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 16,
        child: Stack(
          children: [
            MediaQuery.of(context).size.width > 900
                ? SizedBox(
                    height: MediaQuery.of(context).size.height * 0.5,
                    width: MediaQuery.of(context).size.width * 0.5,
                    child: ListView(
                      shrinkWrap: true,
                      children: <Widget>[
                        const SizedBox(height: 20),
                        const Center(
                          child: Text(
                            'Griller Call',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        GestureDetector(
                          child: Container(
                            margin: EdgeInsets.only(
                              left: MediaQuery.of(context).size.width * 0.15,
                              right: MediaQuery.of(context).size.width * 0.15,
                            ),
                            height: MediaQuery.of(context).size.height * 0.1,
                            width: MediaQuery.of(context).size.width * 0.5,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              borderRadius: BorderRadius.all(
                                Radius.circular(10),
                              ),
                              border: Border.all(color: Colors.grey),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [Text(value1.toString())],
                            ),
                          ),
                          onTap: () {
                            openCallLog();
                          },
                        ),
                        const SizedBox(height: 20),
                        GestureDetector(
                          child: Container(
                            margin: EdgeInsets.only(
                              left: MediaQuery.of(context).size.width * 0.15,
                              right: MediaQuery.of(context).size.width * 0.15,
                            ),
                            height: MediaQuery.of(context).size.height * 0.1,
                            width: MediaQuery.of(context).size.width * 0.5,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              borderRadius: BorderRadius.all(
                                Radius.circular(10),
                              ),
                              border: Border.all(color: Colors.grey),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [Text(value2.toString())],
                            ),
                          ),
                          onTap: () {
                            openCallLog();
                          },
                        ),
                      ],
                    ),
                  )
                : SizedBox(
                    height: MediaQuery.of(context).size.height * 0.4,
                    width: MediaQuery.of(context).size.width * 0.8,
                    child: ListView(
                      shrinkWrap: true,
                      children: <Widget>[
                        const SizedBox(height: 40),
                        const Center(
                          child: Text(
                            'Griller Call',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        GestureDetector(
                          child: Container(
                            margin: EdgeInsets.only(
                              left: MediaQuery.of(context).size.width * 0.05,
                              right: MediaQuery.of(context).size.width * 0.05,
                            ),
                            height: MediaQuery.of(context).size.height * 0.1,
                            //width: MediaQuery.of(context).size.width*0.5,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              borderRadius: BorderRadius.all(
                                Radius.circular(10),
                              ),
                              border: Border.all(color: Colors.grey),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Text(
                                  value1.toString(),
                                  style: TextStyle(fontSize: 15),
                                ),
                              ],
                            ),
                          ),
                          onTap: () {
                            openCallLog();
                          },
                        ),
                        const SizedBox(height: 20),
                        GestureDetector(
                          child: Container(
                            margin: EdgeInsets.only(
                              left: MediaQuery.of(context).size.width * 0.05,
                              right: MediaQuery.of(context).size.width * 0.05,
                            ),
                            height: MediaQuery.of(context).size.height * 0.1,
                            //width: MediaQuery.of(context).size.width*0.5,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              borderRadius: BorderRadius.all(
                                Radius.circular(10),
                              ),
                              border: Border.all(color: Colors.grey),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Text(
                                  value2.toString(),
                                  style: TextStyle(fontSize: 15),
                                ),
                              ],
                            ),
                          ),
                          onTap: () {
                            openCallLog();
                          },
                        ),
                      ],
                    ),
                  ),
            Positioned(
              right: 5,
              top: 5,
              child: GestureDetector(
                child: Icon(Icons.delete),
                onTap: () {
                  Get.back();
                },
              ),
            ),
          ],
        ),
      );
    },
  );
}

Future mobileDetailContainerMobile(BuildContext context) {
  return showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 16,
        child: Stack(
          children: [
            MediaQuery.of(context).size.width > 900
                ? SizedBox(
                    height: MediaQuery.of(context).size.height * 0.5,
                    width: MediaQuery.of(context).size.width * 0.5,
                    child: ListView(
                      shrinkWrap: true,
                      children: <Widget>[
                        const SizedBox(height: 20),
                        const Center(
                          child: Text(
                            'Griller Call',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        GestureDetector(
                          child: Container(
                            margin: EdgeInsets.only(
                              left: MediaQuery.of(context).size.width * 0.15,
                              right: MediaQuery.of(context).size.width * 0.15,
                            ),
                            height: MediaQuery.of(context).size.height * 0.1,
                            width: MediaQuery.of(context).size.width * 0.5,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              borderRadius: BorderRadius.all(
                                Radius.circular(10),
                              ),
                              border: Border.all(color: Colors.grey),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [Text(value1.toString())],
                            ),
                          ),
                          onTap: () {
                            openCallLog();
                          },
                        ),
                        const SizedBox(height: 20),
                        GestureDetector(
                          child: Container(
                            margin: EdgeInsets.only(
                              left: MediaQuery.of(context).size.width * 0.15,
                              right: MediaQuery.of(context).size.width * 0.15,
                            ),
                            height: MediaQuery.of(context).size.height * 0.1,
                            width: MediaQuery.of(context).size.width * 0.5,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              borderRadius: BorderRadius.all(
                                Radius.circular(10),
                              ),
                              border: Border.all(color: Colors.grey),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [Text(value2.toString())],
                            ),
                          ),
                          onTap: () {
                            openCallLog();
                          },
                        ),
                      ],
                    ),
                  )
                : SizedBox(
                    height: MediaQuery.of(context).size.height * 0.4,
                    width: MediaQuery.of(context).size.width * 0.7,
                    child: ListView(
                      shrinkWrap: true,
                      children: <Widget>[
                        const SizedBox(height: 20),
                        const Center(
                          child: Text(
                            'Griller Call',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        GestureDetector(
                          child: Container(
                            margin: EdgeInsets.only(
                              left: MediaQuery.of(context).size.width * 0.1,
                              right: MediaQuery.of(context).size.width * 0.1,
                            ),
                            height: MediaQuery.of(context).size.height * 0.1,
                            //width: MediaQuery.of(context).size.width*0.5,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              borderRadius: BorderRadius.all(
                                Radius.circular(10),
                              ),
                              border: Border.all(color: Colors.grey),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [Text(value1.toString())],
                            ),
                          ),
                          onTap: () {
                            openCallLog();
                          },
                        ),
                        const SizedBox(height: 20),
                        GestureDetector(
                          child: Container(
                            margin: EdgeInsets.only(
                              left: MediaQuery.of(context).size.width * 0.1,
                              right: MediaQuery.of(context).size.width * 0.1,
                            ),
                            height: MediaQuery.of(context).size.height * 0.1,
                            //width: MediaQuery.of(context).size.width*0.5,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              borderRadius: BorderRadius.all(
                                Radius.circular(10),
                              ),
                              border: Border.all(color: Colors.grey),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [Text(value2.toString())],
                            ),
                          ),
                          onTap: () {
                            openCallLog();
                          },
                        ),
                      ],
                    ),
                  ),
            Positioned(
              right: 5,
              top: 5,
              child: GestureDetector(
                child: Icon(Icons.delete),
                onTap: () {
                  Get.back();
                },
              ),
            ),
          ],
        ),
      );
    },
  );
}

Future mobileDetailContainerTablet(BuildContext context) {
  return showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 16,
        child: Stack(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.4,
              width: MediaQuery.of(context).size.width * 0.7,
              child: ListView(
                shrinkWrap: true,
                children: <Widget>[
                  const SizedBox(height: 30),
                  const Center(
                    child: Text(
                      'Griller Call',
                      style: TextStyle(
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  GestureDetector(
                    child: Container(
                      margin: EdgeInsets.only(
                        left: MediaQuery.of(context).size.width * 0.1,
                        right: MediaQuery.of(context).size.width * 0.1,
                      ),
                      height: MediaQuery.of(context).size.height * 0.1,
                      //width: MediaQuery.of(context).size.width*0.5,
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        border: Border.all(color: Colors.grey),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            value1.toString(),
                            style: TextStyle(fontSize: 25),
                          ),
                        ],
                      ),
                    ),
                    onTap: () {
                      Get.back();
                      openCallLog();
                    },
                  ),
                  const SizedBox(height: 40),
                  GestureDetector(
                    child: Container(
                      margin: EdgeInsets.only(
                        left: MediaQuery.of(context).size.width * 0.1,
                        right: MediaQuery.of(context).size.width * 0.1,
                      ),
                      height: MediaQuery.of(context).size.height * 0.1,
                      //width: MediaQuery.of(context).size.width*0.5,
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        border: Border.all(color: Colors.grey),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            value2.toString(),
                            style: TextStyle(fontSize: 25),
                          ),
                        ],
                      ),
                    ),
                    onTap: () {
                      Get.back();
                      openCallLog();
                    },
                  ),
                ],
              ),
            ),
            Positioned(
              right: 5,
              top: 5,
              child: GestureDetector(
                child: Icon(Icons.delete, size: 50),
                onTap: () {
                  Get.back();
                },
              ),
            ),
          ],
        ),
      );
    },
  );
}

final mobileNumber = AppSession.webThemeDic['mobile_number'].toString();
final split = mobileNumber.split(') ');
final Map<int, String> values = {
  for (int i = 0; i < split.length; i++) i: split[i],
};

final value1 = values[0];
final value2 = values[1];
final value3 = values[2];

void openCallLog() async {
  final Uri callLogUri = Uri.parse('content://call_log/calls');
  if (await canLaunchUrl(callLogUri)) {
    await launchUrl(callLogUri);
  } else {
    throw 'Could not open call log';
  }
}

void openEmail() async {
  final Uri emailUri = Uri(
    scheme: 'mailto',
    path: 'example@email.com', // Replace with recipient email
    queryParameters: {
      'subject': 'Hello from Flutter',
      'body': 'This is a test email.',
    },
  );
  if (await canLaunchUrl(emailUri)) {
    await launchUrl(emailUri);
  } else {
    throw 'Could not open the email app';
  }
}

launchAppPrivacy() async {
  Uri url = Uri.parse(AppSession.privacyPolicyUrl);
  if (await canLaunchUrl(url)) {
    await launch(AppSession.privacyPolicyUrl);
  }
}

launchAppTerm() async {
  Uri url = Uri.parse(AppSession.termAndConditionUrl);
  if (await canLaunchUrl(url)) {
    await launch(AppSession.termAndConditionUrl);
  }
}

Future<void> launchAppFacebook(String url) async {
  try {
    if (!await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception('Could not launch');
    }
  } catch (e) {
    Fluttertoast.showToast(msg: "$e");
  }
}

/*
final GlobalKey<NavigatorState> firstTabNavKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> secondTabNavKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> thirdTabNavKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> forthTabNavKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> fifthTabNavKey = GlobalKey<NavigatorState>();

class TabBarController extends StatefulWidget{
  TabBarControllerStatusUpdateInterface tabBarControllerStatusUpdateInterface = TabBarControllerStatusUpdateInterface();
  TabBarController({super.key});

  @override
  State<TabBarController> createState() => TabBarControllerState();
}

class TabBarControllerState extends State<TabBarController>{
  ChatRecent chatRecent = const ChatRecent();
  CallRecent callRecent = const CallRecent();
  ContactList contactList = const ContactList();
  GroupList groupList = const GroupList();
  Settings settings = const Settings();

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      controller:AppSession.tabBarController ,
      tabBar: CupertinoTabBar(
        onTap: (index){
          if(index == 0){

          }else if(index == 1){

          }
          else if(index == 2){

          }
          else if(index == 3){

          }
          else if(index == 4){

          }
         widget.tabBarControllerStatusUpdateInterface.tabLoadedOnScreen(index);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            //title: Text('Tab 1'),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.call),
            //title: Text('Tab 2'),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.contact_phone),
            //title: Text('Tab 3'),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.groups),
            //title: Text('Tab 3'),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            //title: Text('Tab 3'),
          ),
        ],
      ),
      tabBuilder: (context, index)
      {
        if (index == 0) {
          return CupertinoTabView(
            navigatorKey: firstTabNavKey, navigatorObservers: [MyApp.chatRecentObserver],
            builder: (BuildContext context) => chatRecent,
          );
        } else if (index == 1) {
          return CupertinoTabView(
            navigatorKey: secondTabNavKey,
            navigatorObservers: [MyApp.callObserver],
            builder: (BuildContext context) => callRecent,
          );
        } else if (index == 2) {
          return CupertinoTabView(
            navigatorKey: thirdTabNavKey,
            navigatorObservers: [MyApp.contactObserver],
            builder: (BuildContext context) => contactList,
          );
        } else if (index == 3) {
          return CupertinoTabView(
            navigatorKey: forthTabNavKey,
            navigatorObservers: [MyApp.groupObserver],
            builder: (BuildContext context) => groupList,
          );
        }
        else {
          return CupertinoTabView(
            navigatorKey: fifthTabNavKey,
            navigatorObservers: [MyApp.settingsObserver],
            builder: (BuildContext context) => settings,
          );
        }
      },
    );
  }

  @override
  void dispose()
  {
    super.dispose();
  }

  void setTabIndex(int index)
  {
    setState(() {

    });
  }
}

class TabBarControllerStatusUpdateInterface{
  void tabLoadedOnScreen(int tabIndex){}
}*/
