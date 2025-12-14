import 'package:flutter/material.dart';

class AboutApplication extends StatelessWidget {
  const AboutApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barre d'application avec bouton retour
      appBar: AppBar(
        backgroundColor: Color(0xFF482f66),
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: Text(
          "A Propos de LassiExpense",
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'Fortalesia',
          ),
        ),
        centerTitle: true,
      ),

      // Corps de la page avec fond dégradé QUI PREND TOUTE LA HAUTEUR
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF2A0A3D),
              Color(0xFF4B1A69),
              Color(0xFF6D2FA1),
            ],
            stops: [0.5, 0.75, 1.0],
          ),
        ),
        // Le SingleChildScrollView DOIT prendre toute la hauteur
        child: SingleChildScrollView(
          // Important : Permet au contenu de prendre toute la hauteur disponible
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height,
            ),
            child: Padding(
              padding: EdgeInsets.all(12.0),
              child: Text(
                "LassiExpense est une application conçue pour vous aider à mieux gérer votre argent au quotidien.\n"
                "Elle permet d'ajouter vos dépenses, de les organiser par catégories, d'analyser vos habitudes de consommation et de suivre l'évolution de votre budget de manière simple et intuitive.\n\n"
                "L'objectif de LassiExpense est de rendre la gestion financière :\n"
                "✅Accessible : une interface simple et claire\n"
                "✅Rapide : toutes vos dépenses ajoutées en quelques clics\n"
                "✅Utile : des statistiques précises et actualisées\n"
                "✅Flexible : adaptez vos catégories et vos informations selon vos besoins\n\n"
                "Fonctionnalités principales :\n\n"
                "✅Ajout de dépenses détaillées\n"
                "✅Visualisation des dépenses par catégories\n"
                "✅Tableau de bord interactif\n"
                "✅Statistiques et résumés\n"
                "✅Historique des dépenses\n"
                "✅Mode clair / sombre\n"
                "✅Système de connexion et gestion utilisateur\n\n"
                "LassiExpense a été développé pour offrir une expérience fluide, moderne et utile à toute personne souhaitant mieux contrôler son budget.",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ),
        ),
      ),

      // Barre de navigation inférieure
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xFF482f66),
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Accueil"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.attach_money),
            label: "Mes budgets"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_customize_outlined),
            label: "Tableau de Bord"
          ),
        ],
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
      ),
    );
  }
}