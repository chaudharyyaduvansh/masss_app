import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'dart:io' show Platform;

class InterfaceForGoogleAdActivity {
  void interfaceForRewardActivity(RewardAdDisplayStatus rewardDisplayCheck)
  {
    //rewardDisplayCheck = 0 // For Incomplete Reward // Loaded but not show
    //rewardDisplayCheck = 1 // For get Reward
    //rewardDisplayCheck = 2 // For complete Reward Video
    //rewardDisplayCheck = 3 // For failed Reward Video
    //rewardDisplayCheck = 4 // For Show Reward Video
  }
}

enum RewardAdDisplayStatus {
  inCompleteReward,
  readyAdForReward,
  completeReward,
  failedReward,
  showAdReward
}

// for khojein
//app_id: ca-app-pub-7205485202017189~1771510692 // ios
// app_id: ca-app-pub-7205485202017189~1691673548 // android
// app_id: ca-app-pub-3940256099942544/1033173712 // Test

//const String ANDROID_BANNER_UNIT_ID = 'ca-app-pub-7205485202017189/3391959918'; // test
const String ANDROID_BANNER_UNIT_ID = 'ca-app-pub-7205485202017189/5421340925';
const String ANDROID_REWARD_UNIT_ID = 'ca-app-pub-7205485202017189/4080174918';
const String ANDROID_VIDEO_UNIT_ID = 'ca-app-pub-7205485202017189/4080174918';
const String ANDROID_INTERSTITIAL_UNIT_ID = 'ca-app-pub-7205485202017189/9332501597';

const String iOS_BANNER_UNIT_ID = 'ca-app-pub-7205485202017189/1963034531';
const String iOS_REWARD_UNIT_ID = 'ca-app-pub-7205485202017189/1127964431';
const String iOS_VIDEO_UNIT_ID = 'ca-app-pub-7205485202017189/5043550645';
const String iOS_INTERSTITIAL_UNIT_ID = 'ca-app-pub-7205485202017189/3632749326'; 


/*class AdManager {
  int adBannerIsLoaded = 0;
  late final BannerAd myBanner;
  late final AdWidget adWidget;
  late final BannerAdListener listenerBanner;

  // Interstite ad
  late InterstitialAd myInterstitial;
  late InterstitialAd myInterstitialWithUserControl;


  // Reward ad
  late RewardedAd? myRewardAd;
  int _numRewardedLoadAttempts = 0;
  int maxFailedLoadAttempts = 3;
  RewardAdDisplayStatus rewardDisplayCheck = RewardAdDisplayStatus.inCompleteReward;
  InterfaceForGoogleAdActivity interfaceForGoogleAdActivity = InterfaceForGoogleAdActivity();

  AdManager()
  {
    MobileAds.instance.initialize();
    initAdBanner();
    //initAdInterstitial(); // uncomment when u need only
    initAdInterstitialWithUserTapControl();
    initAdReward(); // uncomment when u need only
  }

  //////////////////////////////////
  //       Banner ad             //
  /////////////////////////////////

  // ignore: non_constant_identifier_names
  String banner_Unit_ID()
  {
    if(Platform.isAndroid){
      return ANDROID_BANNER_UNIT_ID;
    }
    else if(Platform.isIOS){
      return iOS_BANNER_UNIT_ID;
    }
    else{
      return '1234567890';
    }
  }

  void initAdBanner()
  {

    // Banner Ad On Any where
    myBanner = BannerAd(
      adUnitId: banner_Unit_ID(),
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        // Called when an ad is successfully received.
        onAdLoaded: (Ad ad) {
          adBannerIsLoaded = 1;
          adWidget = AdWidget(ad: myBanner);
        },
        // Called when an ad request failed.
        onAdFailedToLoad: (Ad ad, LoadAdError error)
        {
          // Dispose the ad here to free resources.
          ad.dispose();
          if (kDebugMode) {
            print('Ad failed to load: $error');
          }
        },
        // Called when an ad opens an overlay that covers the screen.
        onAdOpened: (Ad ad) {
          if (kDebugMode) {
            print('Ad opened.');
          }},
        // Called when an ad removes an overlay that covers the screen.
        onAdClosed: (Ad ad) {
          if (kDebugMode) {
            print('Ad closed.');

          }},
        // Called when an impression occurs on the ad.
        onAdImpression: (Ad ad) {
          if (kDebugMode) {
            print('Ad impression.');
          }
        },
      ),

    );
    myBanner.load();
    adWidget = AdWidget(ad: myBanner);

  }

  Widget adBannerView()
  {
    return Container(
      alignment: Alignment.center,
      child: adWidget,
      width: myBanner.size.width.toDouble(),
      height: myBanner.size.height.toDouble(),
    );
  }

//////////////////////////////////
//      Interstitial Ad         //
//////////////////////////////////
  // ignore: non_constant_identifier_names
  String interstitial_Unit_ID()
  {
    if(Platform.isAndroid){
      return ANDROID_INTERSTITIAL_UNIT_ID;
    }
    else if(Platform.isIOS){
      return iOS_INTERSTITIAL_UNIT_ID;
    }
    else{
      return '1234567890';
    }
  }

  void initAdInterstitial()
  {
    InterstitialAd.load(
        adUnitId: interstitial_Unit_ID(),
        request: const AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (InterstitialAd ad)
          {
            myInterstitial = ad;
          },
          onAdFailedToLoad: (LoadAdError error)
          {
            if (kDebugMode) {
              print('InterstitialAd failed to load: $error');
            }
          },
        )
    );
  }
  void showInterstitialAd()
  {
    myInterstitial.show();
  }

  void initAdInterstitialWithUserTapControl()
  {
    InterstitialAd.load(
        adUnitId: interstitial_Unit_ID(),
        request: const AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
          // Called when an ad is successfully received.
          onAdLoaded: (ad) {
            ad.fullScreenContentCallback = FullScreenContentCallback(
              // Called when the ad showed the full screen content.
                onAdShowedFullScreenContent: (ad) {},
                // Called when an impression occurs on the ad.
                onAdImpression: (ad) {

                },
                // Called when the ad failed to show full screen content.
                onAdFailedToShowFullScreenContent: (ad, err) {
                  // Dispose the ad here to free resources.
                  ad.dispose();
                  rewardDisplayCheck = RewardAdDisplayStatus.inCompleteReward;
                  interfaceForGoogleAdActivity.interfaceForRewardActivity(rewardDisplayCheck);
                  initAdInterstitialWithUserTapControl();
                },
                // Called when the ad dismissed full screen content.
                onAdDismissedFullScreenContent: (ad) {
                  // Dispose the ad here to free resources.
                  ad.dispose();
                  initAdInterstitialWithUserTapControl();
                  rewardDisplayCheck = RewardAdDisplayStatus.completeReward;
                  interfaceForGoogleAdActivity.interfaceForRewardActivity(rewardDisplayCheck);
                },
                // Called when a click is recorded for an ad.
                onAdClicked: (ad) {

                });

            debugPrint('$ad loaded.');
            // Keep a reference to the ad so you can show it later.
            myInterstitialWithUserControl = ad;
            rewardDisplayCheck = RewardAdDisplayStatus.showAdReward;
            interfaceForGoogleAdActivity.interfaceForRewardActivity(rewardDisplayCheck);

          },
          // Called when an ad request failed.
          onAdFailedToLoad: (LoadAdError error) {
            debugPrint('InterstitialAd failed to load: $error');
          },
        ));
  }

  void showInterstitialAdWithUserControl()
  {
    myInterstitialWithUserControl.show();
  }


//////////////////////////////////
//       Reward ad             //
/////////////////////////////////

  static const AdRequest request = AdRequest(
    keywords: <String>['foo', 'bar'],
    contentUrl: 'http://foo.com/bar.html',
    nonPersonalizedAds: true,
  );

  // ignore: non_constant_identifier_names
  String reward_Unit_ID()
  {
    if(Platform.isAndroid){
      return ANDROID_REWARD_UNIT_ID;
    }
    else if(Platform.isIOS){
      return iOS_REWARD_UNIT_ID;
    }
    else{
      return '1234567890';
    }
  }

  void initAdReward()
  {
    RewardedAd.load(
        adUnitId: reward_Unit_ID(),
        request: request,
        rewardedAdLoadCallback: RewardedAdLoadCallback(
          onAdLoaded: (RewardedAd ad)
          {
            if (kDebugMode)
            {
              print('$ad loaded.');
            }
            myRewardAd = ad;
            _numRewardedLoadAttempts = 0;
            rewardDisplayCheck = RewardAdDisplayStatus.showAdReward;
            interfaceForGoogleAdActivity.interfaceForRewardActivity(rewardDisplayCheck);
          },
          onAdFailedToLoad: (LoadAdError error)
          {
            if (kDebugMode)
            {
              print('RewardedAd failed to load: $error');
            }
            rewardDisplayCheck = RewardAdDisplayStatus.failedReward;
            interfaceForGoogleAdActivity.interfaceForRewardActivity(rewardDisplayCheck);
            myRewardAd = null;
            _numRewardedLoadAttempts += 1;
            if (_numRewardedLoadAttempts <= maxFailedLoadAttempts)
            {
              initAdReward();
            }
          },
        ));
  }

  void showRewardedAd()
  {
    if (myRewardAd == null)
    {
      if (kDebugMode) {
        print('Warning: attempt to show rewarded before loaded.');
      }
      return;
    }
    myRewardAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (RewardedAd ad)
      {
        if (kDebugMode)
        {
          print('ad onAdShowedFullScreenContent.');
        }
        rewardDisplayCheck = RewardAdDisplayStatus.showAdReward;
        interfaceForGoogleAdActivity.interfaceForRewardActivity(rewardDisplayCheck);
      },
      onAdDismissedFullScreenContent: (RewardedAd ad)
      {
        if (kDebugMode)
        {
          print('$ad onAdDismissedFullScreenContent.');
        }
        rewardDisplayCheck = RewardAdDisplayStatus.completeReward;
        interfaceForGoogleAdActivity.interfaceForRewardActivity(rewardDisplayCheck);
        ad.dispose();
        initAdReward();
      },
      onAdFailedToShowFullScreenContent: (RewardedAd ad, AdError error)
      {
        if (kDebugMode)
        {
          print('$ad onAdFailedToShowFullScreenContent: $error');
        }
        rewardDisplayCheck = RewardAdDisplayStatus.failedReward;
        interfaceForGoogleAdActivity.interfaceForRewardActivity(rewardDisplayCheck);
        ad.dispose();
        initAdReward();
      },
    );

    myRewardAd!.setImmersiveMode(true);

    myRewardAd!.show(
        onUserEarnedReward: (AdWithoutView ad, RewardItem reward) {
          if (kDebugMode) {
            print('$ad with reward $RewardItem(${reward.amount}, ${reward.type})');
          }
          rewardDisplayCheck = RewardAdDisplayStatus.readyAdForReward;
          interfaceForGoogleAdActivity.interfaceForRewardActivity(rewardDisplayCheck);
        });
    myRewardAd = null;
  }


//////////////////////////////////
//       Video  ad             //
/////////////////////////////////

// ignore: non_constant_identifier_names
  String video_Unit_ID()
  {
    if(Platform.isAndroid){
      return ANDROID_VIDEO_UNIT_ID;
    }
    else if(Platform.isIOS){
      return iOS_VIDEO_UNIT_ID;
    }
    else{
      return '1234567890';
    }
  }


}*/

/////////////////////////////////
//       Android work          //
/////////////////////////////////
/*
1. Regisster app and get App_Id

2. Copy this line of code in AndroidMainfest class

        <meta-data
           android:name="com.google.android.gms.ads.APPLICATION_ID"
           android:value="ca-app-pub-7205485202017189~8859506727"/>

3. Change new appId in 2. meta-data

4. Make Uncomment Ad_Manger code from AppEngine

5. Change banner id, video ad id, reward ad id on top of this class.

6. Copy this line of code in pubspec.yaml class

    google_mobile_ads: ^0.13.2 // and do pub get. find latest

7.  defaultConfig {
        multiDexEnabled true
    }

8. dependencies {
    implementation "androidx.multidex:multidex:2.0.1"
}

*/

/////////////////////////////////
//       iOS work              //
/////////////////////////////////
/*
1. Regisster app and get App_Id
A
2. Copy this line of code in info.plist -> Runner class

         <key>GADApplicationIdentifier</key>
    <string>ca-app-pub-3940256099942544~1458002511</string>
    <key>SKAdNetworkItems</key>
     <array>
        <dict>
          <key>SKAdNetworkIdentifier</key>
          <string>cstr6suwn9.skadnetwork</string>
        </dict>
      </array>

3. Change new appId in 2.

4. Make Uncomment Ad_Manger code from AppEngine

5. Change banner id, video ad id, reward ad id on top of this class.



6. copy this line of code in AppDelegate.swift class

     import GoogleMobileAds

    GADMobileAds.sharedInstance().requestConfiguration.testDeviceIdentifiers =
        [ "2077ef9a63d2b398840261c8221a0c9b" ] // Sample device ID

7.

*/
