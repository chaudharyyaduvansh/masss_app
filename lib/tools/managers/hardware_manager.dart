import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import '../engine/appprofile.dart';

// This is a minimal example demonstrating a play/pause button and a seek bar.
// More advanced examples demonstrating other features can be found in the same
// directory as this example in the GitHub repository.


class HardwareManager
{
  late TakePhotoOrVideo takePhotoOrVideo;
//  late VideoPlayerManager videoPlayerManager;
  HardwareManager()
  {
    takePhotoOrVideo = TakePhotoOrVideo();
   // videoPlayerManager = VideoPlayerManager();
  }
}

/// ///////////////////// ///
/// Device Contacts       ///
/// ////////////////////  ///
class ContactsManager
{
  static const MethodChannel _contactMethodChannel = MethodChannel('ernd.shadow.ae/contacts');
  static var _getAllContactsInProgress = false;

  static Future<List?> getAllContacts() async
  {
    if (_getAllContactsInProgress)
    {
      throw StateError('getAllContacts is already in progress.');
    }
    _getAllContactsInProgress = true;
    try
    {
      final contacts = await _contactMethodChannel.invokeListMethod<Map>('allDeviceContact', {});
      return contacts;
    } finally {
      _getAllContactsInProgress = false;
    }
  }

// iOS Code: Need to write in native iOS
// 1. Need to write below code in AppDelegate, didFinishLaunchingWithOptions function.
// let controller : FlutterViewController = window?.rootViewController as! FlutterViewController
//         let contactsChannel = FlutterMethodChannel(name: "ernd.shadow.ae/contacts",
//                                                       binaryMessenger: controller.binaryMessenger)
//             contactsChannel.setMethodCallHandler({
//               (call: FlutterMethodCall, result: @escaping FlutterResult) -> Void in
//               // This method is invoked on the UI thread.
//               // Handle battery messages.
//
//                 guard call.method == "allDeviceContact" else {
//                     result(FlutterMethodNotImplemented)
//                     return
//                   }
//                 self.allDeviceContact(result: result)
//             })
//
// Function for fetch device Contact.
/*func fetchAllDeviceContact ()->NSMutableArray
    {
        // Need to add privacy contact settings in plist
        let contactArray = NSMutableArray()

        if(contact_permission())
        {
            let contactStore = CNContactStore()
            let keysToFetch = [
                CNContactFormatter.descriptorForRequiredKeys(for: .fullName),
                CNContactEmailAddressesKey,
                CNContactPhoneNumbersKey,
                CNContactImageDataAvailableKey,
                CNContactGivenNameKey,
                CNContactMiddleNameKey,
                CNContactFamilyNameKey,
                CNContactOrganizationNameKey,
                CNContactThumbnailImageDataKey] as [Any]

            // Get all the containers
            var allContainers: [CNContainer] = []
            do
            {
                allContainers = try contactStore.containers(matching: nil)
            }
            catch
            {
                print("Error fetching containers")
            }

            var results: [CNContact] = []

            // Iterate all containers and append their contacts to our results array
            for container in allContainers
            {
                let fetchPredicate = CNContact.predicateForContactsInContainer(withIdentifier: container.identifier)
                do
                {
                    let containerResults = try contactStore.unifiedContacts(matching: fetchPredicate, keysToFetch: keysToFetch as! [CNKeyDescriptor])
                    results.append(contentsOf: containerResults)
                }
                catch
                {
                    print("Error fetching results for container")
                }
            }



            for singleContact in results
            {
                let currentContact = singleContact
                let innerContactDic = NSMutableDictionary()

                //// Contact Name ////
                innerContactDic.setObject(currentContact.givenName, forKey: "firstname" as NSCopying)
                innerContactDic.setObject(currentContact.middleName, forKey: "middlename" as NSCopying)
                innerContactDic.setObject(currentContact.familyName, forKey: "lastname" as NSCopying)
                innerContactDic.setObject(currentContact.organizationName, forKey: "companyname" as NSCopying)

                //// Get List Of Phone Number ////
                let phoneArray = NSMutableArray()
                var phoneString: String!
                for phone in currentContact.phoneNumbers
                {
                    let phoneDic = NSMutableDictionary()
                    if phone.label == CNLabelHome
                    {
                        phoneString = ((phone.value).value(forKey: "digits") as! String)
                        if !phoneString.isEmpty
                        {
                            phoneDic.setObject("home", forKey: "Label" as NSCopying)
                            phoneDic.setObject(phoneString as Any, forKey: "Value" as NSCopying)
                            phoneArray.add(phoneDic)
                        }
                    }
                    else if phone.label == CNLabelWork
                    {
                        phoneString = ((phone.value).value(forKey: "digits") as! String)
                        if !phoneString.isEmpty
                        {
                            phoneDic.setObject("work", forKey: "Label" as NSCopying)
                            phoneDic.setObject(phoneString as Any, forKey: "Value" as NSCopying)
                            phoneArray.add(phoneDic)
                        }
                    }
                    else if phone.label == CNLabelPhoneNumberMobile
                    {
                        phoneString = ((phone.value).value(forKey: "digits") as! String)
                        if !phoneString.isEmpty
                        {
                            phoneDic.setObject("mobile", forKey: "Label" as NSCopying)
                            phoneDic.setObject(phoneString as Any, forKey: "Value" as NSCopying)
                            phoneArray.add(phoneDic)
                        }
                    }
                }

                innerContactDic.setValue(phoneArray, forKey: "Phone_Array")

                //// Get List Of Email Number ////
                let emailArray = NSMutableArray()
                var emailString: String!
                for email in currentContact.emailAddresses
                {
                    let emailDic = NSMutableDictionary()
                    if email.label == CNLabelHome
                    {
                        emailString = (email.value) as String
                        if !emailString.isEmpty
                        {
                            emailDic.setObject("home", forKey: "Label" as NSCopying)
                            emailDic.setObject(emailString as Any, forKey: "Value" as NSCopying)
                            emailArray.add(emailDic)
                        }
                    }
                    else if email.label == CNLabelWork
                    {
                        emailString = (email.value) as String
                        if !emailString.isEmpty
                        {
                            emailDic.setObject("work", forKey: "Label" as NSCopying)
                            emailDic.setObject(emailString as Any, forKey: "Value" as NSCopying)
                            emailArray.add(emailDic)
                        }
                    }
                }

                innerContactDic.setValue(emailArray, forKey: "email_array")
                contactArray.add(innerContactDic);
            }
            print("Phone Numbers: ",contactArray)
        }
        else
        {
            print("Permission Not allowed to take contact: ")

            /*let alertController = UIAlertController(title: "Contact Permission Required", message: "Please enable contact permissions in settings.", preferredStyle: UIAlertController.Style.alert)

                       let okAction = UIAlertAction(title: "Settings", style: .default, handler: {(cAlertAction) in
                           //Redirect to Settings app
                           UIApplication.shared.open(URL(string:UIApplication.openSettingsURLString)!)
                       })

            let cancelAction = UIAlertAction(title: "Cancel", style: UIAlertAction.Style.cancel)
                       alertController.addAction(cancelAction)

                       alertController.addAction(okAction)

                       self.present(alertController, animated: true, completion: nil)*/
        }
        return contactArray
    }


    func contact_permission() -> Bool
    {
        var is_Permission = false
        let store = CNContactStore()
        store.requestAccess(for: .contacts) { (granted, error) in
            if let error = error
            {
                print("failed to request access", error)
                is_Permission = false
            }
            if granted
            {
                is_Permission = true
            }
            else
            {
                is_Permission = false
            }
        }
        return is_Permission
    }*/

// 2. allDeviceContact is the function where we are getting user contact with native code.

// Android Code:
// 1. Add Contact permission in AndroidManifest.xml class
//      <uses-permission android:name="android.permission.READ_CONTACTS" />
//      <uses-permission android:name="android.permission.WRITE_CONTACTS" />
// 2. create on channel object IN mainactivity.kotlin
//     private val CHANNEL = "ernd.shadow.ae/contacts"
// 3.  copy below function in mainactivity.kotlin class.
/* override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine)
    {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler
        {
            call, result ->
            if (call.method == "allDeviceContact")
            {
                val batteryLevel = getDeviceContact()
                result.success(batteryLevel)
            } else {
                result.notImplemented()
            }
            // This method is invoked on the main thread.
            // TODO
        }
    }
  * */

}

/// ///////////////////// ///
/// Location Stuff        ///
/// ////////////////////  ///
// class CurrentLocation
// {
//   //// Step 1. import in pubspec.yaml geolocator: ^10.1.0 and do pub get.
//   //// Step 2. Call this call from App Engine and Make object ready
//   //// Step 3. Call getCurrentLocation function where you want location.
//
//   //// Android Stuff
//   //// Step 3. add below line of code in gradle.properties file
//   ////     android.useAndroidX=true
//   ////     android.enableJetifier=true
//   //// Step 4. add below line of code in android/app/build.gradle
//   ////      compilerSdkVersion  33
//   //// Step 5. add permission in manifest file in path android/app/src/main
//   ////      <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
//   ////      <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
//   ////      <uses-permission android:name="android.permission.ACCESS_BACKGROUND_LOCATION" /> // In case you want in background.
//
//
//   //// iOS Stuff
//   //// Step 6. add below line of code in info.plist file
//   ////          <key>NSLocationTemporaryUsageDescriptionDictionary</key>
//   ////            <dict>
//   ////                <key>YourPurposeKey</key>
//   ////                <string>The example App requires temporary access to the device&apos;s precise location.</string>
//   ////            </dict>
//
//
//   //// Web Stuff
//   //// To use the Geolocator plugin on the web you need to be using Flutter 1.20 or higher. Flutter will automatically add the endorsed geolocator_web package to your application when you add the geolocator: ^6.2.0 dependency to your pubspec.yaml
//
//
//   String currentLatitude = '0.00';
//   String currentLongitude = '0.00';
//   static const String _kLocationServicesDisabledMessage =
//       'Location services are disabled.';
//   static const String _kPermissionDeniedMessage = 'Permission denied.';
//   static const String _kPermissionDeniedForeverMessage =
//       'Permission denied forever.';
//   static const String _kPermissionGrantedMessage = 'Permission granted.';
//
//   final GeolocatorPlatform _geolocatorPlatform = GeolocatorPlatform.instance;
//   StreamSubscription<Position>? _positionStreamSubscription;
//   StreamSubscription<ServiceStatus>? _serviceStatusStreamSubscription;
//   bool positionStreamStarted = false;
//
//   CurrentLocation()
//   {
//     _toggleServiceStatusStream();
//   }
//
//   void _toggleServiceStatusStream()
//   {
//     if (_serviceStatusStreamSubscription == null)
//     {
//       final serviceStatusStream = _geolocatorPlatform.getServiceStatusStream();
//       _serviceStatusStreamSubscription =
//           serviceStatusStream.handleError((error) {
//             _serviceStatusStreamSubscription?.cancel();
//             _serviceStatusStreamSubscription = null;
//           }).listen((serviceStatus) {
//             String serviceStatusValue;
//             if (serviceStatus == ServiceStatus.enabled) {
//               if (positionStreamStarted)
//               {
//                 //_toggleListening();
//               }
//               serviceStatusValue = 'enabled';
//             }
//             else
//             {
//               if (_positionStreamSubscription != null)
//               {
//                 _positionStreamSubscription?.cancel();
//                 _positionStreamSubscription = null;
//                 _updatePositionList(
//                     _PositionItemType.log, 'Position Stream has been canceled');
//               }
//               serviceStatusValue = 'disabled';
//             }
//             _updatePositionList(
//               _PositionItemType.log,
//               'Location service has been $serviceStatusValue',
//             );
//           });
//     }
//   }
//
//   Future<void> getCurrentLocation() async
//   {
//     final hasPermission = await _handlePermission();
//
//     if (!hasPermission)
//     {
//       return;
//     }
//
//
//     final position = await _geolocatorPlatform.getCurrentPosition();
//     _updatePositionList(_PositionItemType.position, position.toString(),);
//     currentLatitude = position.latitude.toString();
//     currentLongitude = position.longitude.toString();
//     if (kDebugMode) {
//       print(position);
//     }
//   }
//
//   void _updatePositionList(_PositionItemType type, String displayValue)
//   {
//     //_positionItems.add(_PositionItem(type, displayValue));
//   }
//
//   bool _isListening() => !(_positionStreamSubscription == null ||
//       _positionStreamSubscription!.isPaused);
//
//   Color _determineButtonColor()
//   {
//     return _isListening() ? Colors.green : Colors.red;
//   }
//
//   Future<bool> _handlePermission() async
//   {
//     bool serviceEnabled;
//     LocationPermission permission;
//
//     // Test if location services are enabled.
//     serviceEnabled = await _geolocatorPlatform.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       // Location services are not enabled don't continue
//       // accessing the position and request users of the
//       // App to enable the location services.
//       _updatePositionList(
//         _PositionItemType.log,
//         _kLocationServicesDisabledMessage,
//       );
//
//       return false;
//     }
//
//     permission = await _geolocatorPlatform.checkPermission();
//     if (permission == LocationPermission.denied)
//     {
//       permission = await _geolocatorPlatform.requestPermission();
//       if (permission == LocationPermission.denied)
//       {
//         // Permissions are denied, next time you could try
//         // requesting permissions again (this is also where
//         // Android's shouldShowRequestPermissionRationale
//         // returned true. According to Android guidelines
//         // your App should show an explanatory UI now.
//         _updatePositionList(
//           _PositionItemType.log,
//           _kPermissionDeniedMessage,
//         );
//         return false;
//       }
//     }
//
//     if (permission == LocationPermission.deniedForever)
//     {
//       // Permissions are denied forever, handle appropriately.
//       _updatePositionList(
//         _PositionItemType.log,
//         _kPermissionDeniedForeverMessage,
//       );
//
//       return false;
//     }
//
//     // When we reach here, permissions are granted and we can
//     // continue accessing the position of the device.
//     _updatePositionList(
//       _PositionItemType.log,
//       _kPermissionGrantedMessage,
//     );
//     return true;
//   }
//
//
//   void openAppSettings() async
//   {
//     final opened = await _geolocatorPlatform.openAppSettings();
//     String displayValue;
//
//     if (opened) {
//       displayValue = 'Opened Application Settings.';
//     } else {
//       displayValue = 'Error opening Application Settings.';
//     }
//
//     _updatePositionList(
//       _PositionItemType.log,
//       displayValue,
//     );
//   }
//
//   void openLocationSettings() async
//   {
//     final opened = await _geolocatorPlatform.openLocationSettings();
//     String displayValue;
//
//     if (opened) {
//       displayValue = 'Opened Location Settings';
//     } else {
//       displayValue = 'Error opening Location Settings';
//     }
//
//     _updatePositionList(
//       _PositionItemType.log,
//       displayValue,
//     );
//   }
//
//   void distroyLocation() {
//     if (_positionStreamSubscription != null)
//     {
//       _positionStreamSubscription!.cancel();
//       _positionStreamSubscription = null;
//     }
//   }
// }

enum _PositionItemType {
  log,
  position,
}

/// ///////////////////// ///
/// Audio Recorder        ///
/// ////////////////////  ///
// Setup 1. add record: ^4.0.0 in pubspec.yaml file

// class InterfaceAudioRecorder
// {
//   void getAudioFilePathAndName(String filename, String filepath){}
// }
// class AudioRecorder extends StatefulWidget
// {
//   AudioRecorder({super.key});
//   InterfaceAudioRecorder interfaceAudioRecorder = InterfaceAudioRecorder();
//   @override
//   State<AudioRecorder> createState() => AudioRecorderState();
// }
// class AudioRecorderState extends State<AudioRecorder>
// {
//   /// set pubspac:   record: ^4.0.0
//   final audioRecorder = Record();
//   int isRecording = 0; // 0 audio not started, 1 audio start or resume, 2 audio pause, 3 audio stop
//   String? audioFilePath;
//   String? audioFileName;
//
//   Directory? appDocDir;
//
//   int timeDuration = 0;
//
//   late Timer _timer;
//
//   String recordTimeInString ="00:00:00";
//   @override
//   void initState()
//   {
//     super.initState();
//     getAudioFilePath();
//
//   }
//
//   void getAudioFilePath() async
//   {
//     appDocDir = await getApplicationDocumentsDirectory();
//   }
//
//   Future<void> startRecording() async
//   {
//     var ms = (DateTime.now()).millisecondsSinceEpoch;
//     var currentTimeInSecond = (ms / 1000).round();
//     audioFileName = '$currentTimeInSecond.mp3';
//
//     Directory appDocDir = await getApplicationDocumentsDirectory();
//     Directory appDocDirFolder =  Directory('${appDocDir.path}/${AppProfile.folderInInternalMemory}/');
//     if(!(await appDocDirFolder.exists()))
//     {
//       Directory appDocDirNewFolder=await appDocDirFolder.create(recursive: true);
//       if (kDebugMode) {
//         print(appDocDirNewFolder.path);
//       }
//     }
//
//     audioFilePath = "${appDocDir?.path}/${AppProfile.folderInInternalMemory}/${audioFileName.toString()}";
//
//     try {
//       if (await audioRecorder.hasPermission())
//       {
//         // We don't do anything with this but printing
//         final isSupported = await audioRecorder.isEncoderSupported(
//           AudioEncoder.pcm16bit,
//         );
//         if (kDebugMode)
//         {
//           print('${AudioEncoder.aacLc.name} supported: $isSupported');
//         }
//         await audioRecorder.start(path: audioFilePath);
//         setState(() {
//           isRecording = 1;
//         });
//         _startTimer();
//       }
//     } catch (e) {
//       if (kDebugMode) {
//         print(e);
//       }
//     }
//   }
//
//   Future<String?> stopRecording() async
//   {
//     final path = await audioRecorder.stop();
//     if (kDebugMode) {
//       print('Audio file path: $path');
//     }
//     setState(() {
//       isRecording = 3;
//     });
//     _timer?.cancel();
//     return path;
//   }
//
//   Future<void> pauseRecording() async
//   {
//     await audioRecorder.pause();
//     setState(() {
//       isRecording = 2;
//     });
//     _timer?.cancel();
//   }
//
//   Future<void> resumeRecording() async
//   {
//     await audioRecorder.resume();
//     setState(() {
//       isRecording = 1;
//     });
//     _timer?.cancel();
//     _startTimer();
//   }
//
//   void _startTimer()
//   {
//     //_timer?.cancel();
//     _timer = Timer.periodic(const Duration(seconds: 1), (Timer t)
//     {
//       setState((){
//         timeDuration++;
//         int h, m, s;
//
//         h = timeDuration ~/ 3600;
//
//         m = ((timeDuration - h * 3600)) ~/ 60;
//
//         s = timeDuration - (h * 3600) - (m * 60);
//         String hh ='00';
//         String mm ='00';
//         String ss ='00';
//
//         if(h.toString().length<2){
//           hh="0$h";
//         }else{
//           hh="$h";
//         }
//         if(m.toString().length<2){
//           mm="0$m";
//         }else{
//           mm="$m";
//         }
//         if(s.toString().length<2){
//           ss="0$s";
//         }else{
//           ss="$s";
//         }
//
//         recordTimeInString = "$hh:$mm:$ss";
//
//       });
//     });
//   }
//
//   @override
//   Widget build(BuildContext context)
//   {
//     return SizedBox(
//       height: 300,
//       width: MediaQuery.of(context).size.width,
//       child:Center(
//         child: Column(
//           children: [
//             const Text("Audio Recorder",
//               style: TextStyle(
//                   color: Colors.black26,
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold),
//             ),
//             Text(recordTimeInString,style: const TextStyle(fontWeight: FontWeight.bold,fontSize: 30,color: Colors.black)),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 GestureDetector(
//                     onTap: (){
//                       if(isRecording==1) {
//                         pauseRecording();
//                       }
//                       else
//                       {
//                         if(isRecording==0) {
//                           startRecording();
//                         }else{
//                           resumeRecording();
//                         }
//                       }
//                     },
//                     child: isRecording==1? const Icon(Icons.pause_circle,size: 50,color: Colors.grey,):const Icon(Icons.play_circle,size: 50,color: Colors.grey)
//                 ),
//                 if(isRecording!=0)
//                   GestureDetector(
//                       onTap: (){
//                         stopRecording();
//                       },
//                       child: const Icon(Icons.stop_circle,size: 50,color: Colors.grey)
//                   ),
//                 if(isRecording==3)
//                   GestureDetector(
//                       onTap: (){
//                         widget.interfaceAudioRecorder.getAudioFilePathAndName(audioFileName!, audioFilePath!);
//                         Navigator.of(context).pop(true);
//                       },
//                       child: const Icon(Icons.send,size: 50,color: Colors.grey)
//                   ),
//               ],)
//           ],
//         ),
//       ),
//     );
//   }
//
//   // Copy this function body where you want to open audio recorder as a alert view.
//   void independentViewAudioRecorder(BuildContext buildContext)
//   {
//     showModalBottomSheet(
//         context: buildContext,
//         isScrollControlled: false,
//         backgroundColor: Colors.transparent,
//         builder: (BuildContext context) => StatefulBuilder(builder: (context, state) => Container(
//             constraints: BoxConstraints(
//                 minHeight: 100, minWidth: double.infinity, maxHeight: MediaQuery.of(context).size.height * 0.21
//             ),
//             decoration: const BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(15.0),
//                   topRight: Radius.circular(15.0),
//                 )
//             ),
//             child:SizedBox(
//               height: MediaQuery.of(context).size.height,
//               width: MediaQuery.of(context).size.width,
//               child: AudioRecorder(),
//             ))));
//   }
//
// }


/// ///////////////////// ///
/// Audio Player          ///
/// ////////////////////  ///

// class AudioPlayerSet extends StatefulWidget with WidgetsBindingObserver
// {
//   AudioPlayerSet({super.key});
//
//   String audioFilePath ='';
//   @override
//   State<AudioPlayerSet> createState() => AudioPlayerSetState();
// }
// class AudioPlayerSetState extends State<AudioPlayerSet>
// {
//   /// add just_audio: ^0.9.36 in pubspec.yaml
//   late AudioPlayer audioPlayer;
//
//   @override
//   void initState()
//   {
//     super.initState();
//     audioPlayer = AudioPlayer();
//     //ambiguate(WidgetsBinding.instance)!.addObserver(this);
//     SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
//       statusBarColor: Colors.black,
//     ));
//     _init();
//   }
//
//
//   Future<void> _init() async
//   {
//     // Inform the operating system of our app's audio attributes etc.
//     // We pick a reasonable default for an app that plays speech.
//     final session = await AudioSession.instance;
//     await session.configure(const AudioSessionConfiguration.speech());
//     // Listen to errors during playback.
//     audioPlayer.playbackEventStream.listen((event) {},
//         onError: (Object e, StackTrace stackTrace) {
//           if (kDebugMode) {
//             print('A stream error occurred: $e');
//           }
//         });
//     // Try to load audio from a source and catch any errors.
//     try {
//       // AAC example: https://dl.espressif.com/dl/audio/ff-16b-2c-44100hz.aac
//       //await audioPlayer.setAudioSource(AudioSource.uri(Uri.parse("https://s3.amazonaws.com/scifri-episodes/scifri20181123-episode.mp3")));
//       await audioPlayer.setAudioSource(AudioSource.file(widget.audioFilePath));
//
//     } catch (e) {
//       if (kDebugMode) {
//         print("Error loading audio source: $e");
//       }
//     }
//   }
//   @override
//   void dispose() {
//     //ambiguate(WidgetsBinding.instance)!.removeObserver(this);
//     // Release decoders and buffers back to the operating system making them
//     // available for other apps to use.
//     audioPlayer.dispose();
//     super.dispose();
//   }
//
//   @override
//   void didChangeAppLifecycleState(AppLifecycleState state)
//   {
//     if (state == AppLifecycleState.paused) {
//       // Release the player's resources when not in use. We use "stop" so that
//       // if the app resumes later, it will still remember what position to
//       // resume from.
//       audioPlayer.stop();
//     }
//   }
//
//   /// Collects the data useful for displaying in a seek bar, using a handy
//   /// feature of rx_dart to combine the 3 streams of interest into one.
//   /*Stream<PositionData> get _positionDataStream =>
//       Rx.combineLatest3<Duration, Duration, Duration?, PositionData>(
//           audioPlayer.positionStream,
//           audioPlayer.bufferedPositionStream,
//           audioPlayer.durationStream,
//               (position, bufferedPosition, duration) => PositionData(
//               position, bufferedPosition, duration ?? Duration.zero));*/
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         body: SafeArea(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               // Display play/pause button and volume/speed sliders.
//               ControlButtons(audioPlayer),
//               // Display seek bar. Using StreamBuilder, this widget rebuilds
//               // each time the position, buffered position or duration changes.
//               /*StreamBuilder<PositionData>(
//                 stream: _positionDataStream,
//                 builder: (context, snapshot) {
//                   final positionData = snapshot.data;
//                   return SeekBar(
//                     duration: positionData?.duration ?? Duration.zero,
//                     position: positionData?.position ?? Duration.zero,
//                     bufferedPosition:
//                     positionData?.bufferedPosition ?? Duration.zero,
//                     onChangeEnd: audioPlayer.seek,
//                   );
//                 },
//               ),*/
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
// class ControlButtons extends StatelessWidget {
//   final AudioPlayer player;
//
//   const ControlButtons(this.player, {Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         // Opens volume slider dialog
//         IconButton(
//           icon: const Icon(Icons.volume_up),
//           onPressed: () {
//             /*showSliderDialog(
//               context: context,
//               title: "Adjust volume",
//               divisions: 10,
//               min: 0.0,
//               max: 1.0,
//               value: player.volume,
//               stream: player.volumeStream,
//               onChanged: player.setVolume,
//             );*/
//           },
//         ),
//
//         /// This StreamBuilder rebuilds whenever the player state changes, which
//         /// includes the playing/paused state and also the
//         /// loading/buffering/ready state. Depending on the state we show the
//         /// appropriate button or loading indicator.
//         StreamBuilder<PlayerState>(
//           stream: player.playerStateStream,
//           builder: (context, snapshot) {
//             final playerState = snapshot.data;
//             final processingState = playerState?.processingState;
//             final playing = playerState?.playing;
//             if (processingState == ProcessingState.loading ||
//                 processingState == ProcessingState.buffering) {
//               return Container(
//                 margin: const EdgeInsets.all(8.0),
//                 width: 64.0,
//                 height: 64.0,
//                 child: const CircularProgressIndicator(),
//               );
//             } else if (playing != true) {
//               return IconButton(
//                 icon: const Icon(Icons.play_arrow),
//                 iconSize: 64.0,
//                 onPressed: player.play,
//               );
//             } else if (processingState != ProcessingState.completed) {
//               return IconButton(
//                 icon: const Icon(Icons.pause),
//                 iconSize: 64.0,
//                 onPressed: player.pause,
//               );
//             } else {
//               return IconButton(
//                 icon: const Icon(Icons.replay),
//                 iconSize: 64.0,
//                 onPressed: () => player.seek(Duration.zero),
//               );
//             }
//           },
//         ),
//         // Opens speed slider dialog
//         StreamBuilder<double>(
//           stream: player.speedStream,
//           builder: (context, snapshot) => IconButton(
//             icon: Text("${snapshot.data?.toStringAsFixed(1)}x",
//                 style: const TextStyle(fontWeight: FontWeight.bold)),
//             onPressed: () {
//               /*showSliderDialog(
//                 context: context,
//                 title: "Adjust speed",
//                 divisions: 10,
//                 min: 0.5,
//                 max: 1.5,
//                 value: player.speed,
//                 stream: player.speedStream,
//                 onChanged: player.setSpeed,
//               );*/
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }


/// ///////////////////// ///
/// Take Photo and Video  ///
/// ////////////////////  ///
/*
Take Photo From Camera And Gallery Start
  Step 1: add this framework in pub.dev image_picker: ^1.0.7
* */

class TakePhotoOrVideo
{
  Future<XFile?> openGalleryForPhoto(BuildContext context) async
  {
    final XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery);
    return image;
  }

  Future<XFile?> openGalleryForVideo(BuildContext context) async
  {
    final XFile? video = await ImagePicker().pickVideo(source: ImageSource.gallery);
    return video;
  }

  Future<XFile?> openCameraForPhoto(BuildContext context) async
  {
    final XFile? image = await ImagePicker().pickImage(source: ImageSource.camera);
    return image;
  }

  Future<XFile?> openCameraForVideo(BuildContext context) async
  {
    final XFile? video = await ImagePicker().pickVideo(source: ImageSource.camera);
    return video;
  }

  alertDialogForGetSinglePhoto(BuildContext context)
  {
    return showDialog(context: context,builder: (BuildContext context){
      return AlertDialog(
        title: const Text("Choose photo from ",style: TextStyle(color: Colors.blue),),
        content: SingleChildScrollView(
          child: ListBody(
            children: [
              const Divider(height: 1,color: Colors.blue,),
              ListTile(
                onTap: () async {
                  Navigator.pop(context);
                 await openGalleryForPhoto(context);
                },
                title: const Text("Gallery"),
                leading: const Icon(Icons.account_box,color: Colors.blue,),
              ),
              const Divider(height: 1,color: Colors.blue,),
              ListTile(
                onTap: () async {
                  Navigator.pop(context);
                 await openCameraForPhoto(context);
                },
                title: const Text("Camera"),
                leading: const Icon(Icons.camera,color: Colors.blue,),
              ),
            ],
          ),
        ),
      );
    });
  }

  alertDialogForGetSingleVideo(BuildContext context)
  {
    return showDialog(context: context,builder: (BuildContext context){
      return AlertDialog(
        title: const Text("Choose photo from ",style: TextStyle(color: Colors.blue),),
        content: SingleChildScrollView(
          child: ListBody(
            children: [
              const Divider(height: 1,color: Colors.blue,),
              ListTile(
                onTap: (){
                  Navigator.pop(context);
                  openGalleryForPhoto(context);
                },
                title: const Text("Gallery"),
                leading: const Icon(Icons.account_box,color: Colors.blue,),
              ),
              const Divider(height: 1,color: Colors.blue,),
              ListTile(
                onTap: (){
                  Navigator.pop(context);
                  openCameraForPhoto(context);
                },
                title: const Text("Camera"),
                leading: const Icon(Icons.camera,color: Colors.blue,),
              ),
            ],
          ),
        ),
      );
    });
  }
}

/*
Take Photo From Camera And Gallery End
* */

/// ///////////////////// ///
/// Video Player          ///
/// ////////////////////  ///
/*
Step 1: add this framework in pub.dev video_player: ^2.8.2
*/
// class VideoPlayerManager
// {
//   VideoPlayerController setupVideoFromNetwork(String networkVideoPath)
//   {
//     VideoPlayerController controller =  VideoPlayerController.networkUrl(Uri.parse(
//         networkVideoPath))
//       ..initialize().then((_)
//       {
//         // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
//       });
//     return controller;
//   }
//
//   // VideoPlayerController setupVideoFromFile(String filePath)
//   // {
//   //   VideoPlayerController controller = VideoPlayerController.file(File(filePath))
//   //     ..initialize().then((_)
//   //     {
//   //       // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
//   //     });
//   //   return controller;
//   // }
//
//   // Widget customVideoPlayer(String filePath)
//   // {
//   //   VideoPlayerController controller = setupVideoFromFile(filePath);
//   //   controller.setLooping(true);
//   //   return Stack(children: [
//   //     ClipRRect(
//   //         borderRadius: BorderRadius.circular(15),
//   //         child: VideoPlayer(controller)
//   //     ),
//   //
//   //     Center(
//   //       child:  Container(
//   //         height: 100,
//   //         width: 100,
//   //         decoration: BoxDecoration(
//   //           color: Colors.transparent,
//   //           border: Border.all( width: 0, color:Colors.transparent),
//   //           borderRadius: const BorderRadius.all(Radius.circular(15)),
//   //         ),
//   //         child: GestureDetector(
//   //           onTap: (){
//   //             if(controller.value.isPlaying){
//   //               controller.pause();
//   //             }else{
//   //               controller.play();
//   //             }
//   //           },
//   //           child: Icon(
//   //             controller.value.isPlaying ? Icons.pause_circle_filled : Icons.play_circle,
//   //             size: 30,color: Colors.white,
//   //           ),
//   //         ),),
//   //     ),
//   //   ],
//   //   );
//   // }
//
// }