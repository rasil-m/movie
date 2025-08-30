import 'package:flutter/material.dart';
import 'package:movie/home/view/home_view.dart';
import 'package:movie/home/vm/home_vm.dart';
import 'package:movie/onboarding/onboading_screen.dart';
import 'package:movie/onboarding/welcome2.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => HomeVm(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const OnboadingScreen(),
    );
  }
}
