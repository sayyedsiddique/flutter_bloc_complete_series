import 'package:flutter/material.dart';
import 'package:flutter_bloc_complete_series/components/internet_exception_widget.dart';
import 'package:flutter_bloc_complete_series/components/round_button.dart';
import 'package:flutter_bloc_complete_series/config/routes/routes_name.dart';
import 'package:flutter_bloc_complete_series/data/exceptions/app_exceptions.dart';
import 'package:flutter_bloc_complete_series/services/splash/splash_services.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  SplashServices splashServices = SplashServices  ();

  @override
  void initState() {
    splashServices.isLogin(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: (){
        print("FloatingActionButton");
        throw NoInternetException("");
      }),
      body: Center(child: Text("Splash Screen", style: TextStyle(fontSize: 30),))
    );
  }
}