import 'package:flutter/material.dart';
import 'package:flutter_bloc_complete_series/views/login/bloc/login_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PasswordInputWidget extends StatelessWidget {
  final FocusNode passwordFocusNote;
  const PasswordInputWidget({Key? key, required this.passwordFocusNote})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc, LoginStates>(
      buildWhen: (previous, current) => current.password != previous.password,
      builder: (context, state) {
        print("password widget build");
        return TextFormField(
          keyboardType: TextInputType.text,
          focusNode: passwordFocusNote,
          obscureText: true,
          decoration: InputDecoration(
            hintText: 'Password',
            border: OutlineInputBorder(),
          ),
          onChanged: (value) {
            context.read<LoginBloc>().add(PasswordChanged(password: value));
          },
          validator: (value) {
            if (value!.isEmpty) {
              return 'Enter password';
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
