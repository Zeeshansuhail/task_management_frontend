import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_management_frontend/res/AppContextExtension.dart';
import 'package:task_management_frontend/res/Resources.dart';

import '../../../bloc/login/login_bloc.dart';
import '../../../bloc/login/login_event.dart';
import '../../../bloc/login/login_state.dart';
import '../../../view_model/login_viewmodel.dart';
import 'login_button.dart';

class LoginForm extends StatelessWidget {
  final LoginViewModel viewModel;

  const LoginForm({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final resource = context.resources;

    return BlocBuilder<LoginBloc, LoginState>(
      builder: (context, state) {
        // Check if password visibility is enabled in the current state.
        final isPasswordVisible = state.isPasswordVisible;

        return Column(
          children: [
            // Email Field
            _buildEmailField(resource),

            const SizedBox(height: 15),

            // Password Field
            _buildPasswordField(resource, context, isPasswordVisible),

            const SizedBox(height: 20),

            // Loader while logging in
            if (state is LoginLoading) const CircularProgressIndicator(),

            const SizedBox(height: 20),

            // Login Button
            if (state is! LoginLoading)
              LoginButton(
                onPressed: () {
                  if (viewModel.validateInput()) {
                    final loginBloc = context.read<LoginBloc>();
                    viewModel.submitLogin(loginBloc);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please correct the errors in the form'),
                        backgroundColor: Colors.redAccent,
                      ),
                    );
                  }
                },
              ),
          ],
        );
      },
    );
  }

  // Builds the email input field
  Widget _buildEmailField(Resources resource) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Username',
          style: resource.font.copyWith(
            color: resource.color.whiteColor,
            fontSize: resource.dimension.defaultText,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: viewModel.usernameController,
          decoration: InputDecoration(
            hintText: 'Please enter your Username',
            hintStyle: resource.font.copyWith(
              color: Colors.grey,
              fontSize: resource.dimension.smallText,
              fontWeight: FontWeight.w600,
            ),
            errorText:
                viewModel.validateUsername(viewModel.usernameController.text),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6.0),
            ),
            filled: true,
            fillColor: Colors.white,
          ),
          keyboardType: TextInputType.emailAddress,
          validator: (value) => viewModel.validateUsername(value ?? ''),
        ),
      ],
    );
  }

  // Builds the password input field with visibility toggle
  Widget _buildPasswordField(
      Resources resource, BuildContext context, bool isPasswordVisible) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Password',
          style: resource.font.copyWith(
            color: resource.color.whiteColor,
            fontSize: resource.dimension.defaultText,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: viewModel.passwordController,
          decoration: InputDecoration(
            hintText: 'Please enter your Password',
            hintStyle: resource.font.copyWith(
              color: Colors.grey,
              fontSize: resource.dimension.smallText,
              fontWeight: FontWeight.w600,
            ),
            errorText:
                viewModel.validatePassword(viewModel.passwordController.text),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6.0),
            ),
            filled: true,
            fillColor: Colors.white,
            suffixIcon: IconButton(
              color: Colors.grey,
              icon: Icon(
                isPasswordVisible ? Icons.visibility_off : Icons.visibility,
              ),
              onPressed: () {
                final loginBloc = context.read<LoginBloc>();
                // Toggles password visibility using BLoC
                viewModel.togglePasswordVisibility(loginBloc);
              },
            ),
          ),
          obscureText:
              !isPasswordVisible, // Use state value to toggle visibility
          validator: (value) => viewModel.validatePassword(value ?? ''),
        ),
      ],
    );
  }
}
