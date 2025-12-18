
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class FireBaseApi {
 
 final _firebasemessaging = FirebaseMessaging.instance;
 final FirebaseFirestore _firestore = FirebaseFirestore.instance;



 Future<void> initNotifications() async{
     //request permissions from user
    //  NotificationSettings settings 
    await _firebasemessaging.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );

     //fetch FCM device token
  final token  = await _firebasemessaging.getToken();
     //print the token

// print("deviceToken" + " " + token.toString() + "Token End");
     

     //subscribe to a topic

   await  _firebasemessaging.subscribeToTopic('oddsAlert');
 }


  //  void listenFCM() async {
  //   FirebaseMessaging.onMessage.listen((RemoteMessage message) {
  //     RemoteNotification? notification = message.notification;
  //     AndroidNotification? android = message.notification?.android;
  //     if (notification != null && android != null && !kIsWeb) {
  //       flutterLocalNotificationsPlugin.show(
  //         notification.hashCode,
  //         notification.title,
  //         notification.body,
  //         NotificationDetails(
  //           android: AndroidNotificationDetails(
  //             channel.id,
  //             channel.name,
  //             // TODO add a proper drawable resource to android, for now using
  //             //      one that already exists in example app.
  //             icon: 'launch_background',
  //           ),
  //         ),
  //       );
  //     }
  //   });
  // }

  //  void loadFCM() async {
  //   if (!kIsWeb) {
  //     channel = const AndroidNotificationChannel(
  //       'high_importance_channel', // id
  //       'High Importance Notifications', // title
  //       description:
  //           'This channel is used for important notifications.', // description
  //       importance: Importance.high,
  //       enableVibration: true,
  //     );
  //     flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
  //     await flutterLocalNotificationsPlugin
  //         .resolvePlatformSpecificImplementation<
  //             AndroidFlutterLocalNotificationsPlugin>()
  //         ?.createNotificationChannel(channel);
  //     await FirebaseMessaging.instance
  //         .setForegroundNotificationPresentationOptions(
  //       alert: true,
  //       badge: true,
  //       sound: true,
  //     );
  //   }
  // }


  //handle loading games here

  //

    Future<List<Map<String, dynamic>>> fetchOdds() async {
    try {
      QuerySnapshot snapshot = await _firestore.collection('odds').get();
      return snapshot.docs.map<Map<String, dynamic>>((doc) => doc.data() as Map<String, dynamic>).toList();
    } catch (e) {
      print('Error fetching odds: $e');
      return [];
    }
  }

Future<String> fetchJoinUsUrl() async {
  try {
    QuerySnapshot snapshot = await _firestore.collection('joinUsLinks').limit(1).get();
    if (snapshot.docs.isNotEmpty) {
      Map<String, dynamic> data = snapshot.docs.first.data() as Map<String, dynamic>;
      print(data["url"]);
      return data['url'] as String; // Assuming the URL is stored under the key 'url'
    } else {
      return 'https://bit.ly/4dU55UO'; // Return the specific URL when no URLs are found
    }
  } catch (e) {
    print('Error fetching join URLs: $e');
    return 'https://bit.ly/4dU55UO';
  }
}

}