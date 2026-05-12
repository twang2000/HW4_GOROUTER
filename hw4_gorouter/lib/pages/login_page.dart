import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../authentication/authentication_bloc.dart';
import '../authentication/authentication_event.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login'), centerTitle: true),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () {
                context.read<AuthenticationBloc>().add(
                  AuthenticationLoginEvent(),
                );
              },
              child: const Text('Login'),
            ),
          ),
        ),
      ),
    );
  }
}
