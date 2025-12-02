import 'dart:convert';
import 'dart:ui';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../main.dart';
import '../engine/appsession.dart';

/*
Step 1: Write below line in main()
          Map<String, Map<String, String>> languages = await initLanguage();
          await AppProfile.readDataFromInternalMemory();
Step 2: Change runApp() to runApp( MyApp(languages: languages,));
Step 3: Create one Map() in MyApp class
          final Map<String, Map<String, String>> languages;
Step 4: MyApp class create constructor.
          const MyApp({super.key, required this.languages});
Step 5: Add get GetMaterialApp() function
          locale: appEngine.localizationController.locale,
Step 6: Add this like again in GetMaterialApp() function
          translations: TranslateMessages(languages: languages),
Step 7: Create localization manager object in AppEngin.
          final localizationController = Get.put( LocalizationController());
 */


class LocalizationController extends GetxController implements GetxService
{
  static const String COUNTRY_CODE = 'country_code';
  static const String LANGUAGE_CODE = 'language_code';

  List<LanguageModel> languagesArray = [
    LanguageModel(imageUrl: "xx", languageName: 'English', countryCode: 'US', languageCode: 'en'),
    LanguageModel(imageUrl: "xx", languageName: 'Arabic', countryCode: 'UKA', languageCode: 'ar'),
  ];

  LocalizationController() {
    loadCurrentLanguage();
  }

  Locale _locale = const Locale("en", "US");
  bool _isLtr = true;
  List<LanguageModel> _languages = [];
  Locale get locale => _locale;
  bool get isLtr => _isLtr;
  List<LanguageModel> get languages => _languages;

  void setLanguage(Locale locale) {
    Get.updateLocale(locale);
    _locale = locale;
    if (_locale.languageCode == 'en') {
      _isLtr = false;
    } else {
      _isLtr = true;
    }
    saveLanguage(_locale);
    update();
  }

  void loadCurrentLanguage() async
  {
    _locale = Locale(AppSession.sharedPreferences.getString(LANGUAGE_CODE) ??
        languagesArray[0].languageCode,
        AppSession.sharedPreferences.getString(COUNTRY_CODE) ??
            languagesArray[0].countryCode);
    _isLtr = _locale.languageCode != 'en';
    for (int index = 0; index < languagesArray.length; index++) {
      if (languagesArray[index].languageCode == _locale.languageCode) {
        _selectedIndex = index;
        break;
      }
    }
    _languages = [];
    _languages.addAll(languagesArray);
    update();
  }

  void saveLanguage(Locale locale) async
  {
    AppSession.sharedPreferences.setString(
        LANGUAGE_CODE, locale.languageCode);
    AppSession.sharedPreferences.setString(COUNTRY_CODE, locale.countryCode!);
  }

  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  void setSelectIndex(int index) {
    _selectedIndex = index;
    update();
  }

  void searchLanguage(String query) {
    if (query.isEmpty) {
      _languages = [];
      _languages = languagesArray;
    } else {
      _selectedIndex = -1;
      _languages = [];
      languagesArray.forEach((language) async {
        if (language.languageName.toLowerCase().contains(query.toLowerCase())) {
          _languages.add(language);
        }
      });
    }
    update();
  }
}

class LanguageModel {
  String imageUrl;
  String languageName;
  String languageCode;
  String countryCode;

  LanguageModel({
    required this.imageUrl,
    required this.languageName,
    required this.countryCode,
    required this.languageCode});
}

Future<Map<String, Map<String, String>>> initLanguage() async
{
  AppSession.sharedPreferences = await SharedPreferences.getInstance();
  Get.lazyPut(() => AppSession.sharedPreferences);
  //Get.lazyPut(() => LocalizationController(sharedPreferences: AppSession.sharedPreferences));

  // Retrieving localized data
  Map<String, Map<String, String>> languages = {};
  for(LanguageModel languageModel in MyApp.appEngine.localizationController.languagesArray)
  {
    String jsonStringValues =  await rootBundle.loadString('assets/language/${languageModel.languageCode}.json');
    Map<String, dynamic> mappedJson = jsonDecode(jsonStringValues);
    Map<String, String> json = {};

    mappedJson.forEach((key, value) {
      json[key] = value.toString();
    });
    languages['${languageModel.languageCode}_${languageModel.countryCode}'] = json;
  }
  return languages;
}


class TranslateMessages extends Translations
{
  final Map<String, Map<String, String>> languages;
  TranslateMessages({required this.languages});

  @override
  Map<String, Map<String, String>> get keys {
    return languages;
  }
}