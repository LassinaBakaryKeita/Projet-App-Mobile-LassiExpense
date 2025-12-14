/*import 'package:flutter/material.dart';
import 'package:lassi_expense/pages/home_page.dart';
import 'package:lassi_expense/pages/my_budgets_page.dart';
import 'package:lassi_expense/pages/dashboard_page.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 1;

  final List<Widget> _pages = [
    Homepage(),
    MyBudgetsPage(),
    DashboardPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xFF482f66),
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Accueil",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.attach_money),
            label: "Mes budgets",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_customize_outlined),
            label: "Tableau de Bord",
          ),
        ],
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}*/




import 'package:flutter/material.dart';
import 'package:lassi_expense/pages/home_page.dart';
import 'package:lassi_expense/pages/my_budgets_page.dart';
import 'package:lassi_expense/pages/dashboard_page.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  // Index de l'onglet actuellement sélectionné
  int indexSelectionne = 1;

  // Liste des pages correspondant aux onglets
  final List<Widget> pages = [
    Homepage(),
    MyBudgetsPage(),
    DashboardPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Corps avec les pages empilées
      body: IndexedStack(
        index: indexSelectionne,
        children: pages,
      ),
      
      // Barre de navigation inférieure
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xFF482f66),
        items: [
          // Onglet Accueil
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Accueil",
          ),
          // Onglet Mes budgets
          BottomNavigationBarItem(
            icon: Icon(Icons.attach_money),
            label: "Mes budgets",
          ),
          // Onglet Tableau de Bord
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_customize_outlined),
            label: "Tableau de Bord",
          ),
        ],
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        currentIndex: indexSelectionne,
        onTap: (index) {
          // Changer l'onglet sélectionné
          setState(() {
            indexSelectionne = index;
          });
        },
      ),
    );
  }
}


