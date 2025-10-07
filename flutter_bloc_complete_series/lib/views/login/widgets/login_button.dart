import 'package:flutter/material.dart';
import 'package:flutter_bloc_complete_series/config/routes/routes_name.dart';
import 'package:flutter_bloc_complete_series/utils/enums.dart';
import 'package:flutter_bloc_complete_series/utils/flushbar_helper.dart';
import 'package:flutter_bloc_complete_series/views/login/bloc/login_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginButton extends StatelessWidget {
  final formKey;

  const LoginButton({Key? key, required this.formKey}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginBloc, LoginStates>(
      listenWhen: (previous, current) =>
          current.postApiStatus != previous.postApiStatus,
      listener: (context, state) {
        // Login Loading
        if (state.postApiStatus == PostApiStatus.loading) {
          FlushBarHelper.flashBarNormalMessage('Submitting', context);
        }

        // Login Success
        if (state.postApiStatus == PostApiStatus.success) {
          // navigatiing after login
          Navigator.pushNamed(context, RoutesName.homeScreen);

          FlushBarHelper.flashBarSuccessMessage(
            'Logged In Successfull',
            context,
          );
        }

        // Login Error
        if (state.postApiStatus == PostApiStatus.error) {
          FlushBarHelper.flashBarErrorMessage(state.error.toString(), context);
        }
      },
      child: BlocBuilder<LoginBloc, LoginStates>(
        buildWhen: (previous, current) =>
            current.postApiStatus != previous.postApiStatus,
        builder: (context, state) {
          return ElevatedButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                print("login details submitted");
                context.read<LoginBloc>().add(LoginButtonEvent());
              }
            },
            child: state.postApiStatus == PostApiStatus.loading
                ? CircularProgressIndicator()
                : Text('Login'),
          );
        },
      ),
    );
  }
}
