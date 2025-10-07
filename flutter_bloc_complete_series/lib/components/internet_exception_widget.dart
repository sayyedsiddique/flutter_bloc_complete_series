// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class InternetExceptionWidget extends StatelessWidget {
  final VoidCallback onPress;
  const InternetExceptionWidget({Key? key, required this.onPress})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: MediaQuery.of(context).size.height * .15),
        Icon(Icons.cloud_off, color: Colors.red, size: 50),
        Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Center(
            child: Text(
              "We're unable to show results.\nPlease check your internet connection.",
              textAlign: TextAlign.center,
            ),
          ),
        ),
        SizedBox(height: MediaQuery.of(context).size.height * .1),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50),
          child: ElevatedButton(
            onPressed: onPress,
            child: Center(
              child: Text("TRY", style: Theme.of(context).textTheme.bodySmall),
            ),
          ),
        ),
      ],
    );
  }
}
