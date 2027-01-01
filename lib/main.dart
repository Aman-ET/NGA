import 'package:flutter/material.dart';
import 'package:nga/core/theme/app_theme.dart';
import 'package:nga/repositories/product_repository.dart';
import 'package:nga/view/screens/main/main_shell_screen.dart';
import 'package:nga/viewmodels/home_viewmodel.dart';
import 'package:nga/viewmodels/main_shell_viewmodel.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  final ProductRepository productRepository;

  const MyApp({
    super.key,
    this.productRepository = const MockProductRepository(),
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<MainShellViewModel>(
          create: (_) => MainShellViewModel(),
        ),
        ChangeNotifierProvider<HomeViewModel>(
          create: (_) =>
              HomeViewModel(repository: productRepository)..loadHomeData(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const MainShellScreen(),
      ),
    );
  }
}
