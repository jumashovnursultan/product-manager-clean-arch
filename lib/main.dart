import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'title',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
//         useMaterial3: true,
//       ),
//       home: const ProductPage(),
//     );
//   }
// }

// ===== КОНТРАКТЫ ДЛЯ ВИДЖЕТОВ =====
abstract class UIButton {
  Widget build(String text, VoidCallback onPressed);
}

abstract class UITextField {
  Widget build(String hint);
}

abstract class UICard {
  Widget build(Widget child);
}

// ===== АБСТРАКТНАЯ ФАБРИКА (контракт для фабрик) =====
abstract class UIFactory {
  UIButton createButton();
  UITextField createTextField();
  UICard createCard();
}

// ===== iOS СЕМЕЙСТВО =====
class IOSButton implements UIButton {
  @override
  Widget build(String text, VoidCallback onPressed) {
    return CupertinoButton(
      color: CupertinoColors.activeBlue,
      onPressed: onPressed,
      child: Text(text),
    );
  }
}

class IOSTextField implements UITextField {
  @override
  Widget build(String hint) {
    return CupertinoTextField(placeholder: hint, padding: EdgeInsets.all(12));
  }
}

class IOSCard implements UICard {
  @override
  Widget build(Widget child) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CupertinoColors.systemBackground,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10),
        ],
      ),
      child: child,
    );
  }
}

// ФАБРИКА iOS - создаёт всё семейство iOS виджетов
class IOSUIFactory implements UIFactory {
  @override
  UIButton createButton() => IOSButton();

  @override
  UITextField createTextField() => IOSTextField();

  @override
  UICard createCard() => IOSCard();
}

// ===== ANDROID СЕМЕЙСТВО =====
class AndroidButton implements UIButton {
  @override
  Widget build(String text, VoidCallback onPressed) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
      onPressed: onPressed,
      child: Text(text),
    );
  }
}

class AndroidTextField implements UITextField {
  @override
  Widget build(String hint) {
    return TextField(
      decoration: InputDecoration(hintText: hint, border: OutlineInputBorder()),
    );
  }
}

class AndroidCard implements UICard {
  @override
  Widget build(Widget child) {
    return Card(
      elevation: 4,
      margin: EdgeInsets.all(8),
      child: Padding(padding: EdgeInsets.all(16), child: child),
    );
  }
}

// ФАБРИКА Android - создаёт всё семейство Android виджетов
class AndroidUIFactory implements UIFactory {
  @override
  UIButton createButton() => AndroidButton();

  @override
  UITextField createTextField() => AndroidTextField();

  @override
  UICard createCard() => AndroidCard();
}

// ===== WEB СЕМЕЙСТВО =====
class WebButton implements UIButton {
  @override
  Widget build(String text, VoidCallback onPressed) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      ),
      onPressed: onPressed,
      child: Text(text),
    );
  }
}

class WebTextField implements UITextField {
  @override
  Widget build(String hint) {
    return TextField(
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
      ),
    );
  }
}

class WebCard implements UICard {
  @override
  Widget build(Widget child) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: child,
    );
  }
}

// ФАБРИКА Web - создаёт всё семейство Web виджетов
class WebUIFactory implements UIFactory {
  @override
  UIButton createButton() => WebButton();

  @override
  UITextField createTextField() => WebTextField();

  @override
  UICard createCard() => WebCard();
}

// ===== ИСПОЛЬЗОВАНИЕ - ЧИСТЫЙ КОД! =====
class LoginScreen extends StatelessWidget {
  final UIFactory uiFactory; // ← Одна фабрика для ВСЕХ виджетов!

  const LoginScreen({required this.uiFactory});

  @override
  Widget build(BuildContext context) {
    // Создаём виджеты через фабрику
    final button = uiFactory.createButton();
    final textField = uiFactory.createTextField();
    final card = uiFactory.createCard();

    return Scaffold(
      body: Center(
        child: card.build(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Вход', style: TextStyle(fontSize: 24)),
              SizedBox(height: 20),
              textField.build('Email'),
              SizedBox(height: 12),
              textField.build('Пароль'),
              SizedBox(height: 20),
              button.build('Войти', () {
                print('Login clicked');
              }),
            ],
          ),
        ),
      ),
    );
  }
}

// ===== В main.dart выбираешь платформу =====
void main() {
  UIFactory factory;

  // Автоматический выбор по платформе
  if (Platform.isIOS) {
    factory = IOSUIFactory();
  } else if (Platform.isAndroid) {
    factory = AndroidUIFactory();
  } else {
    factory = WebUIFactory();
  }

  // Или ручной выбор для тестирования
  // factory = IOSUIFactory();    // Для тестирования iOS стиля
  // factory = AndroidUIFactory(); // Для тестирования Android стиля
  // factory = WebUIFactory();     // Для тестирования Web стиля

  runApp(MyApp(uiFactory: factory));
}

class MyApp extends StatelessWidget {
  final UIFactory uiFactory;

  const MyApp({required this.uiFactory});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: LoginScreen(uiFactory: uiFactory));
  }
}
