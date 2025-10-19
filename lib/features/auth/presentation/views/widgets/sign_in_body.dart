import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_football/core/utils/constats.dart';
import 'package:learn_football/features/auth/presentation/manager/auth_cubits/login_cubit/login_cubit.dart';
import 'package:learn_football/navigation/normal_navigation.dart';
import 'sign_up_body.dart';

class SignInBody extends StatefulWidget {
  const SignInBody({super.key});

  @override
  State<SignInBody> createState() => _SignInBodyState();
}

class _SignInBodyState extends State<SignInBody> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  String? emailError;
  String? passwordError;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginCubit(),
      child: BlocConsumer<LoginCubit, LoginStates>(
        listener: (context, state) {
          if (state is SuccessLoginState) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Login successful ✅'),
                backgroundColor: Colors.green,
              ),
            );
             Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => NormalBottom()),
            );
          } else if (state is FailureLoginState) {
            setState(() {
              if (state.errorMessage.contains('email')) {
                emailError = state.errorMessage;
                passwordError = null;
              } else if (state.errorMessage.contains('password')) {
                passwordError = state.errorMessage;
                emailError = null;
              } else {
                emailError = null;
                passwordError = state.errorMessage;
              }
            });
          }
        },
        builder: (context, state) {
          final cubit = context.read<LoginCubit>();

          return Center(
            child: Card(
              color: const Color.fromARGB(255, 93, 92, 92),
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: 320,
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Sign In",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: kprimarycolor,
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Email
                        TextFormField(
                          controller: emailController,
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.email, color: kprimarycolor),
                            labelText: 'Email',
                            border: const OutlineInputBorder(),
                            errorText: emailError,
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Email is required';
                            } else if (!value.contains('@')) {
                              return 'Enter a valid email';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 15),

                        // Password
                        TextFormField(
                          controller: passwordController,
                          obscureText: true,
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.lock, color: kprimarycolor),
                            labelText: 'Password',
                            border: const OutlineInputBorder(),
                            errorText: passwordError,
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Password is required';
                            } else if (value.length < 6) {
                              return 'Password too short';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),

                        // Button
                        state is LoadingLoginState
                            ? CircularProgressIndicator(color: kprimarycolor)
                            : GestureDetector(
                                onTap: () {
                                  setState(() {
                                    emailError = null;
                                    passwordError = null;
                                  });

                                  if (_formKey.currentState!.validate()) {
                                    cubit.signInmethod(
                                      email: emailController.text.trim(),
                                      password: passwordController.text.trim(),
                                    );
                                  }
                                },
                                child: Container(
                                  height: 45,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xffF71C24),
                                        Color(0xffFF4D6D), 
                                      ],
                                      begin: Alignment.topLeft, 
                                      end: Alignment.bottomRight, 
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),

                                  child: const Center(
                                    child: Text(
                                      "Sign In",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                        const SizedBox(height: 20),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Don't have an account? "),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => SignUpBody(),
                                  ),
                                );
                              },
                              child: Text(
                                "Sign Up",
                                style: TextStyle(
                                  color: kprimarycolor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
