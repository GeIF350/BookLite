import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'providers/book_provider.dart';
import 'ui/pages/onboarding_page.dart';
import 'ui/pages/login_page.dart';
import 'ui/pages/home_page.dart';
import 'ui/pages/book_detail_page.dart';
import 'ui/pages/book_form_page.dart';

void main() {
  runApp(const BookLiteApp());
}

class BookLiteApp extends StatelessWidget {
  const BookLiteApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => BookProvider()..loadBooks()),
      ],
      child: MaterialApp(
        title: 'BookLite',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple, // muda aqui para qualquer cor principal
            brightness: Brightness.light,
          ),
        ),
        initialRoute: '/onboarding',
        routes: {
          '/onboarding': (_) => const OnboardingPage(),
          '/login': (_) => const LoginPage(),
          '/home': (_) => const HomePage(),
          '/book_detail': (_) => const BookDetailPage(),
          '/book_form': (_) => const BookFormPage(),
        },
      ),
    );
  }
}