// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_complete_series/utils/validations.dart';
import 'package:flutter_bloc_complete_series/views/login/bloc/login_bloc.dart';

class EmailInputWidget extends StatelessWidget {
  final FocusNode emailFocusNote;
  const EmailInputWidget({Key? key, required this.emailFocusNote})
    : super(key: key);

  @override
  Widget build(BuildContext context) {

    return BlocBuilder<LoginBloc, LoginStates>(
      buildWhen: (previous, current) => current.email != previous.email,
      builder: (context, state) {
            print("email widget build");
        return TextFormField(
          keyboardType: TextInputType.emailAddress,
          focusNode: emailFocusNote,
          decoration: InputDecoration(
            hintText: 'Email',
            border: OutlineInputBorder(),
          ),
          onChanged: (value) {
            context.read<LoginBloc>().add(EmailChanged(email: value));
          },
          validator: (value) {
            if (!Validations.emailValidation(value.toString())) {
              return 'Your email is not validate  ';
            } else {
              return null;
            }
          },
          onFieldSubmitted: (value) {},
        );
      },
    );
  }
}
