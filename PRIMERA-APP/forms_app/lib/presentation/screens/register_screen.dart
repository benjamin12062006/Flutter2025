// register_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forms_app/presentation/blocs/blocs_Registro/cubit/register_cubit.dart' hide FormState;
import 'package:forms_app/presentation/widgets/widgets.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro')),
      body: BlocProvider(create: (context) => 
        RegisterCubit(), child: const _RegisterView()
      )
    );
  }
}

class _RegisterView extends StatelessWidget {
  const _RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),

        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const FlutterLogo(size: 100),
              _RegisterForm(),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

class _RegisterForm extends StatelessWidget {
  const _RegisterForm({super.key});

  @override
  Widget build(BuildContext context) {
    final registerCubit = context.watch<RegisterCubit>();
    final userName = registerCubit.state.username;
    final email = registerCubit.state.email;
    final password = registerCubit.state.password;
    return Form(
      child: Column(
        children: [
          CustomTextFormField(
            label: 'Nombre De Usuario',
            onChanged: registerCubit.usernameChanged,
            errorMessage: userName.errorMessage,
          ),
          const SizedBox(height: 10),
          CustomTextFormField(
            label: 'Correo Electrónico',
            onChanged: (p0) {
              registerCubit.emailChanged(p0); // Actualizamos el estado del cubit
            },
            errorMessage: email.errorMessage,
          ),
          const SizedBox(height: 10),
          CustomTextFormField(
            label: 'Contraseña',
            onChanged: (p0) {
              registerCubit.passwordChanged(p0);
            },
            errorMessage: password.errorMessage,
            obscureText: true,
          ),

          const SizedBox(height: 10),

          FilledButton.tonalIcon(
            onPressed: () {
              registerCubit.onSubmit();
            },
            icon: const Icon(Icons.save),
            label: const Text('Crear cuenta'),
          ),
        ],
      ),
    );
  }
}
