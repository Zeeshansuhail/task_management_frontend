import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_management_frontend/core/snakbar.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';

import '../../bloc/login/login_bloc.dart';
import '../../bloc/login/login_state.dart';
import '../../model/respository/login_repository.dart';
import '../../model/service/api_service/auth_service.dart';
import '../../model/service/local_db_service/shared_pref_service.dart';
import '../../view_model/login_viewmodel.dart';
import 'widgets/login_form.dart';

class LoginPage extends StatelessWidget {
  final LoginViewModel viewModel = LoginViewModel();
  final loginRepository = LoginRepository(AuthService());
  final sharedPrefService = SharedPrefService();

  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;
    return BlocProvider(
      create: (_) => LoginBloc(loginRepository, sharedPrefService),
      child: Scaffold(
        backgroundColor: resource.color.backgroundColor,
        body: BlocListener<LoginBloc, LoginState>(
          listener: (context, state) {
            if (state is LoginSuccess) {
              FocusScope.of(context).unfocus();
              AppSnackBars.snackBar(
                  context: context, content: 'Login Successfully Verified');
              context.pushReplacementNamed('home');
            } else if (state is LoginFailure) {
              AppSnackBars.errorSnackBar(
                  context: context, content: state.error);
            }
          },
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: resource.screenHeight * 0.25,
                    child: Center(
                      child: FlutterLogo(size: resource.dimension.logoSize),
                    ),
                  ),
                  Text(
                    'Welcome back !',
                    style: resource.font.copyWith(
                        fontSize: resource.dimension.smallTitleText,
                        fontWeight: FontWeight.bold,
                        color: resource.color.whiteColor,
                        height: 1.0,
                        letterSpacing: 1.0),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Enter your credentials below',
                    style: resource.font.copyWith(
                      fontSize: resource.dimension.mediumText,
                      color: Colors.white54,
                    ),
                  ),
                  const SizedBox(height: 35),
                  LoginForm(viewModel: viewModel),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
