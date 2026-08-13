import 'package:flutter/material.dart';
import 'package:to_do/app.dart';
import 'package:to_do/services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await NotificationService.init();

  runApp(const ToDoApp());
}