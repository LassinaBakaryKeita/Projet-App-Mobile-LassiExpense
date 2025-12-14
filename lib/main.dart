
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lassi_expense/models/budget_model.dart';
import 'package:lassi_expense/models/user_model.dart'; // Import ajouté
import 'package:lassi_expense/pages/main_navigation.dart';
import 'package:lassi_expense/pages/home_page.dart'; // Import ajouté

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final authModel = AuthModel();
  await authModel.loadCurrentUser();
  
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BudgetModel()),
        Provider<AuthModel>.value(value: authModel),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    final authModel = Provider.of<AuthModel>(context, listen: false);
    
    return MaterialApp(
      title: 'Lassi Expense',
      theme: ThemeData(
        primaryColor: Color(0xFF482f66),
        scaffoldBackgroundColor: Colors.white,
        // Ajoutez d'autres couleurs du thème ici
        drawerTheme: DrawerThemeData(
          backgroundColor: Color(0xFF482f66),
        ),
      ),
      home: authModel.currentUser != null ? MainNavigation() : Homepage(),
      debugShowCheckedModeBanner: false,
    );
  }
}






