import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'data/repositories/product_repository_impl.dart';
import 'presentation/bloc/product_cubit.dart';
import 'presentation/screens/product_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProductCubit(ProductRepositoryImpl())..loadProducts(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'PostShop',
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF131A33),
          colorScheme: const ColorScheme.dark(
            primary: Color(0xFF44A8FF),
            secondary: Color(0xFF5ED2A0),
            surface: Color(0xFF1E274A),
            error: Color(0xFFFF6B6B),
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF131A33),
            foregroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
          ),
          snackBarTheme: const SnackBarThemeData(
            backgroundColor: Color(0xFF2A3565),
            contentTextStyle: TextStyle(color: Colors.white),
          ),
          useMaterial3: true,
        ),
        home: const ProductPage(),
      ),
    );
  }
}
