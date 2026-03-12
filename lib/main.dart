import 'package:flutter/material.dart';
import 'package:khel_suchna/route_assignment_screen.dart';
import 'package:get/get.dart';
import 'package:khel_suchna/screens/store_details_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      getPages: [
        GetPage(
          name: '/store-details',
          page: () => const StoreDetailsScreen(),
        ),
      ],
      debugShowCheckedModeBanner: false,
      title: 'Aavin',

      theme: ThemeData(
        primaryColor: const Color(0xff1BA6C8),
        scaffoldBackgroundColor: Colors.grey[100],
        fontFamily: 'Roboto',
      ),

      home: const RouteAssignmentScreen(),
    );
  }
}