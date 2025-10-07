import 'package:flutter/material.dart';
import 'package:flutter_bloc_complete_series/config/routes/routes_name.dart';
import 'package:flutter_bloc_complete_series/services/storage/local_storage.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
        actions: [
          IconButton(
            onPressed: (){
              LocalStorage localStorage = LocalStorage();

              localStorage.cleanValue('token').then((value){
                localStorage.cleanValue('isLogin').then((value) {
                  Navigator.pushNamed(context, RoutesName.loginScreen);
                });
              });
            }, 
            icon: Icon(Icons.logout)
            )
        ],
      ),
      body: Center(
        child: Text("Home Page"),
      ),
    );
  }
}