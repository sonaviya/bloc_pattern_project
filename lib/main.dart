import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'auth/auth/auth_repository.dart';
import 'auth/auth/login_bloc.dart';
import 'auth/auth/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    name: "BlocPatternProject",
    options: FirebaseOptions(
      apiKey: "AIzaSyB1KBXkiWCRbbr-oowpSzVSAeqHgnTZF4E",
      appId: '1:959407514966:ios:2a5161a25977e1b30aa2f7',
      messagingSenderId: '959407514966',
      projectId: 'bloc-pattern-project',
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => AuthRepository(),
      child: BlocProvider(
        create: (context) => AuthBloc(
          authRepository: RepositoryProvider.of<AuthRepository>(context),
        ),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(primarySwatch: Colors.blue),
          home: LoginScreen(),
        ),
      ),
    );
  }
}
