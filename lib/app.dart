import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:provider/provider.dart';
import 'package:laza_app/presentation/screens/splash_screen.dart';
import 'package:laza_app/presentation/screens/onboarding_screen.dart';
import 'package:laza_app/presentation/screens/get_started_screen.dart';
import 'package:laza_app/presentation/screens/signup_screen.dart';
import 'package:laza_app/presentation/screens/login_screen.dart';
import 'package:laza_app/presentation/screens/forgot_password_screen.dart';
import 'package:laza_app/presentation/screens/verification_code_screen.dart';
import 'package:laza_app/presentation/screens/new_password_screen.dart';
import 'package:laza_app/presentation/screens/product_details_screen.dart';
import 'package:laza_app/presentation/screens/reviews_screen.dart';
import 'package:laza_app/presentation/screens/add_review_screen.dart';
import 'package:laza_app/presentation/screens/cart_screen.dart';
import 'package:laza_app/presentation/screens/address_screen.dart';
import 'package:laza_app/presentation/screens/payment_screen.dart';
import 'package:laza_app/presentation/screens/add_card_screen.dart';
import 'package:laza_app/presentation/screens/order_confirmed_screen.dart';
import 'package:laza_app/presentation/screens/account_info_screen.dart';
import 'package:laza_app/presentation/screens/password_screen.dart';
import 'package:laza_app/presentation/screens/settings_screen.dart';
import 'package:laza_app/presentation/screens/home_page.dart';
import 'package:laza_app/presentation/theme/app_theme.dart';
import 'package:laza_app/providers/language_provider.dart';
=======
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/get_started_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/login_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/verification_code_screen.dart';
import 'screens/new_password_screen.dart';
import 'screens/product_details_screen.dart';
import 'screens/reviews_screen.dart';
import 'screens/add_review_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/address_screen.dart';
import 'screens/payment_screen.dart';
import 'screens/add_card_screen.dart';
import 'screens/order_confirmed_screen.dart';
import 'home/home_page.dart';
import 'theme/app_theme.dart';
>>>>>>> 4d0746d (first)

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    return ChangeNotifierProvider(
      create: (_) => LanguageProvider(),
      child: Consumer<LanguageProvider>(
        builder: (context, languageProvider, _) {
          return ValueListenableBuilder<ThemeMode>(
            valueListenable: AppTheme.themeMode,
            builder: (context, mode, child) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                title: "Laza",
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: mode,
                routes: {
                  '/': (context) => const SplashScreen(),
                  '/onboarding': (context) => const OnboardingScreen(),
                  '/get-started': (context) => const GetStartedScreen(),
                  '/signup': (context) => const SignUpScreen(),
                  '/login': (context) => const LoginScreen(),
                  '/forgot-password': (context) => const ForgotPasswordScreen(),
                  '/verification': (context) => const VerificationCodeScreen(),
                  '/new-password': (context) => const NewPasswordScreen(),
                  '/home': (context) => const HomePage(),
                  '/product-details': (context) => const ProductDetailsScreen(),
                  '/reviews': (context) => const ReviewsScreen(),
                  '/add-review': (context) => const AddReviewScreen(),
                  '/cart': (context) => const CartScreen(),
                  '/address': (context) => const AddressScreen(),
                  '/payment': (context) => const PaymentScreen(),
                  '/add-card': (context) => const AddCardScreen(),
                  '/order-confirmed': (context) => const OrderConfirmedScreen(),
                  '/account-info': (context) => const AccountInfoScreen(),
                  '/password': (context) => const PasswordScreen(),
                  '/settings': (context) => const SettingsScreen(),
                },
              );
            },
          );
        },
      ),
=======
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: AppTheme.themeMode,
      builder: (context, mode, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: "laza",
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: mode,
          routes: {
            '/': (context) => const SplashScreen(),
            '/onboarding': (context) => const OnboardingScreen(),
            '/get-started': (context) => const GetStartedScreen(),
            '/signup': (context) => const SignUpScreen(),
            '/login': (context) => const LoginScreen(),
            '/forgot-password': (context) => const ForgotPasswordScreen(),
            '/verification': (context) => const VerificationCodeScreen(),
            '/new-password': (context) => const NewPasswordScreen(),
            '/home': (context) => const HomePage(),
            '/product-details': (context) => const ProductDetailsScreen(),
            '/reviews': (context) => const ReviewsScreen(),
            '/add-review': (context) => const AddReviewScreen(),
            '/cart': (context) => const CartScreen(),
            '/address': (context) => const AddressScreen(),
            '/payment': (context) => const PaymentScreen(),
            '/add-card': (context) => const AddCardScreen(),
            '/order-confirmed': (context) => const OrderConfirmedScreen(),
          },
        );
      },
>>>>>>> 4d0746d (first)
    );
  }
}
