import 'package:flutter/material.dart';
import 'package:laza_app/app.dart';
import 'package:laza_app/core/locator.dart';
import 'package:laza_app/presentation/controllers/auth_controller.dart';
import 'package:laza_app/core/services/feedback_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // setup simple DI
  Locator.setup();
  
  // initialize services
  await FeedbackService.instance.init();
  
  // initialize auth state
  AuthController.instance.init();
  
  runApp(const App());
}

import 'app.dart';


void main() {
  runApp(const App());
}

