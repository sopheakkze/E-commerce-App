import 'package:app/controllers/product_controller.dart';
import 'package:app/payment/billing_detail.dart';
import 'package:app/personalization/profile/about_me.dart';
import 'package:app/personalization/profile/my_address.dart';
import 'package:app/personalization/profile/nofication_app.dart';
import 'package:app/personalization/settings/setting.dart';
import 'package:app/screen/got_otp_screen.dart';
import 'package:app/screen/otp_screen.dart';
import 'package:app/screen/wecome_screen.dart';
import 'package:app/theme/theme.dart';
import 'package:app/utils/navigation_menu.dart';
import 'package:app/view/product_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize NavigationController globally
  Get.put(NavigationController());
  Get.lazyPut(() => ProductController());

  await Supabase.initialize(
    url: 'https://ffqjhpiyadzbfzjiobvn.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZmcWpocGl5YWR6YmZ6amlvYnZuIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDA0MTAzOTUsImV4cCI6MjA1NTk4NjM5NX0.UCwX-DxA0KTvDUR0HOMKH7C7rGJxBM4GySaBeFngQhc',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FLutter Demo',
      theme: lightMode,
      // home:  const ProductView(),
      home:  const NavigationMenu(),
      // home:  const WecomeScreen(),s                 '                                                   
      // home: const SettingScreen(),
      // home: const OtpScreen(),
      // home: const GotOtpScreen()
      // home: const AboutMe()
      // home: const MyAddressScreen()
      // home: const NotificationScreen(),
      // home: const BillingDetailScreen(),
    );
  }
}

