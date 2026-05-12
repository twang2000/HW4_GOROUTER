import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../authentication/authentication_bloc.dart';
import '../authentication/authentication_event.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Container(
            height: 64,
            alignment: Alignment.center,
            color: const Color(0xFFFEF7FF),
            child: const Text('Profile', style: TextStyle(fontSize: 28)),
          ),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      context.read<AuthenticationBloc>().add(
                        AuthenticationLogoutEvent(),
                      );
                    },
                    child: const Text('Logout'),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
