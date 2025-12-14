import 'package:flutter/material.dart';
import 'package:lassi_expense/drawers_pages/dark_light.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:lassi_expense/drawers_pages/about_application.dart';
import 'package:lassi_expense/drawers_pages/noter_application.dart';
import 'package:lassi_expense/models/budget_model.dart';
import 'package:lassi_expense/pages/home_page.dart';
import 'package:lassi_expense/models/user_model.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<BudgetModel>(
      builder: (context, modeleBudget, child) {
        // Récupérer tous les budgets
        final budgets = modeleBudget.budgets;
        
        // Calculer la somme totale de toutes les dépenses
        double totalDepenses = budgets.fold(0.0, (somme, budget) {
          return somme + (budget["montantDepense"] ?? 0.0);
        });

        // Récupérer les 3 dépenses les plus récentes
        List<Map<String, dynamic>> depensesRecent = _obtenirDepensesRecentes(budgets);

        // Préparer les données pour le pie chart
        List<PieChartSectionData> sectionsDiagramme = _obtenirSectionsDiagramme(budgets, totalDepenses);

        return Scaffold(
          // Barre d'application avec titre
          appBar: AppBar(
            backgroundColor: Color(0xFF482f66),
            title: Text(
              "Tableau de Bord",
              style: TextStyle(color: Colors.white, fontFamily: 'Fortalesia'),
            ),
            centerTitle: true,
          ),

          // Tiroir de navigation
          drawer: Consumer<AuthModel>(
            builder: (context, modeleAuth, child) {
              final utilisateur = modeleAuth.currentUser;
              
              return Drawer(
                backgroundColor: Color(0xFF482f66),
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    // En-tête du tiroir avec informations utilisateur
                    UserAccountsDrawerHeader(
                      accountName: Text(
                        utilisateur?.nomComplet ?? "Utilisateur",
                        style: TextStyle(color: Colors.white),
                      ),
                      accountEmail: Text(
                        utilisateur?.email ?? "Non connecté",
                        style: TextStyle(color: Colors.white),
                      ),
                      currentAccountPicture: CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Text(
                          utilisateur?.initials ?? "U",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFF4F4698),
                      ),
                    ),
                    
                    // Option "À propos" avec feedback tactile amélioré
                    ListTile(
                      leading: Icon(Icons.info_outline, color: Colors.white),
                      title: Text("À propos", style: TextStyle(color: Colors.white)),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => AboutApplication()),
                        );
                      },
                      // Propriétés pour améliorer le feedback tactile
                      tileColor: Colors.transparent,
                      hoverColor: Colors.white.withValues(alpha: 0.1),
                      splashColor: Colors.white.withValues(alpha: 0.2),
                      focusColor: Colors.white.withValues(alpha: 0.1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),

                    // Option "Mode Sombre/Clair" avec feedback tactile amélioré
                    ListTile(
                      leading: Icon(Icons.brightness_6, color: Colors.white),
                      title: Text("Dark Mode / Light Mode", style: TextStyle(color: Colors.white)),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => DarkLight()),
                        );
                      },
                      // Propriétés pour améliorer le feedback tactile
                      tileColor: Colors.transparent,
                      hoverColor: Colors.white.withValues(alpha: 0.1),
                      splashColor: Colors.white.withValues(alpha: 0.2),
                      focusColor: Colors.white.withValues(alpha: 0.1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),

                    // Option "Noter l'application" avec feedback tactile amélioré
                    ListTile(
                      leading: Icon(Icons.star_border_outlined, color: Colors.white),
                      title: Text("Noter l'application", style: TextStyle(color: Colors.white)),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => NoterApplication()),
                        );
                      },
                      // Propriétés pour améliorer le feedback tactile
                      tileColor: Colors.transparent,
                      hoverColor: Colors.white.withValues(alpha: 0.1),
                      splashColor: Colors.white.withValues(alpha: 0.2),
                      focusColor: Colors.white.withValues(alpha: 0.1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                    
                    // Option "Déconnexion" avec feedback tactile amélioré
                    ListTile(
                      leading: Icon(Icons.logout, color: Colors.white),
                      title: Text("Déconnexion", style: TextStyle(color: Colors.white)),
                      onTap: () async {
                        // Déconnexion de l'utilisateur
                        await modeleAuth.logout();
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => Homepage()),
                          (route) => false,
                        );
                      },
                      // Propriétés pour améliorer le feedback tactile
                      tileColor: Colors.transparent,
                      hoverColor: Colors.white.withValues(alpha: 0.1),
                      splashColor: Colors.white.withValues(alpha: 0.2),
                      focusColor: Colors.white.withValues(alpha: 0.1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                  ],
                ),
              );
            },
          ),

          // Corps de la page avec fond dégradé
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
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Sous-titre de la page
                  SizedBox(height: 8),
                  Center(
                    child: Text(
                      "Vue d'ensemble de vos finances",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  // CARTE 1 : Total des dépenses
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // En-tête de la carte avec icône
                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.blue.withAlpha(25),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.attach_money,
                                  color: Colors.blue,
                                  size: 24,
                                ),
                              ),
                              SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Total des Dépenses",
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.grey[700],
                                      ),
                                    ),
                                    // Affichage du montant total
                                    Text(
                                      "${totalDepenses.toStringAsFixed(2)} DH",
                                      style: TextStyle(
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF2A1A42),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          // Description sous le montant
                          SizedBox(height: 12),
                          Text(
                            "Somme de toutes vos dépenses actuelles",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  // CARTE 2 : Dépenses récentes
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Titre de la carte
                          Row(
                            children: [
                              Icon(
                                Icons.history,
                                color: Color(0xFFF9A825),
                              ),
                              SizedBox(width: 10),
                              Text(
                                "Dépenses Récentes",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF2A1A42),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16),

                          // Vérification si des dépenses récentes existent
                          if (depensesRecent.isEmpty)
                            // Message si aucune dépense récente
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 20),
                              child: Center(
                                child: Text(
                                  "Aucune dépense récente",
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            )
                          else
                            // Affichage des 3 dépenses les plus récentes
                            ...depensesRecent.map((depense) {
                              return Container(
                                margin: EdgeInsets.only(bottom: 12),
                                padding: EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.grey[50],
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: Colors.white),
                                ),
                                child: Row(
                                  children: [
                                    // Icône de catégorie avec emoji
                                    Container(
                                      padding: EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: Colors.orange.withAlpha(25),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Text(
                                        _obtenirEmojiCategorie(depense["category"] ?? "Autre"),
                                        style: TextStyle(fontSize: 16),
                                      ),
                                    ),
                                    SizedBox(width: 12),
                                    // Détails de la dépense
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            depense["description"] ?? "Pas de description",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          SizedBox(height: 4),
                                          Text(
                                            "${depense["montantDepense"]} DH • ${depense["date"]}",
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  // CARTE 3 : Diagramme circulaire
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Titre du diagramme
                          Row(
                            children: [
                              Icon(
                                Icons.pie_chart,
                                color: Color(0xFFF9A825),
                              ),
                              SizedBox(width: 10),
                              Text(
                                "Répartition par Catégorie",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF2A1A42),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16),

                          // Vérification si des données sont disponibles
                          if (totalDepenses == 0)
                            // Message si aucune donnée à afficher
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 40),
                              child: Center(
                                child: Text(
                                  "Aucune donnée à afficher",
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            )
                          else
                            // Affichage du diagramme circulaire
                            Column(
                              children: [
                                // Diagramme circulaire FlChart
                                SizedBox(
                                  height: 200,
                                  child: PieChart(
                                    PieChartData(
                                      sections: sectionsDiagramme,
                                      centerSpaceRadius: 40,
                                    ),
                                  ),
                                ),

                                SizedBox(height: 20),
                                
                                // Légende du diagramme
                                Wrap(
                                  spacing: 12,
                                  runSpacing: 8,
                                  children: sectionsDiagramme.map((section) {
                                    String categorie = _obtenirCategorieParCouleur(section.color);
                                    return Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        // Point de couleur pour la légende
                                        Container(
                                          width: 12,
                                          height: 12,
                                          decoration: BoxDecoration(
                                            color: section.color,
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                        SizedBox(width: 6),
                                        // Nom de la catégorie
                                        Text(
                                          categorie,
                                          style: TextStyle(fontSize: 12),
                                        ),
                                      ],
                                    );
                                  }).toList(),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
                  ),

                  // Section des idées d'améliorations futures
                  SizedBox(height: 30),
                  Card(
                    color: Color(0xFFF5F3FF),
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Idées d'améliorations futures :",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF482f66),
                            ),
                          ),
                          SizedBox(height: 8),
                          // Liste des améliorations suggérées
                          _construireItemAmelioration("📊 Graphique d'évolution mensuelle"),
                          _construireItemAmelioration("💰 Objectifs d'épargne"),
                          _construireItemAmelioration("📈 Tendances de dépenses"),
                          _construireItemAmelioration("🔔 Notifications intelligentes"),
                          _construireItemAmelioration("🌙☀️ Mode Dark/Light"),
                          _construireItemAmelioration(" 🔐Connexion via Compte Google "),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // Méthode pour obtenir les dépenses les plus récentes
  List<Map<String, dynamic>> _obtenirDepensesRecentes(List<Map<String, dynamic>> budgets) {
    // Copier et trier la liste par date (du plus récent au plus ancien)
    List<Map<String, dynamic>> trie = List.from(budgets);
    trie.sort((a, b) {
      DateTime? dateA = _parserDate(a["date"]);
      DateTime? dateB = _parserDate(b["date"]);
      return dateB?.compareTo(dateA ?? DateTime(1900)) ?? 0;
    });
    
    // Retourner les 3 premiers éléments (les plus récents)
    return trie.take(3).toList();
  }

  // Méthode pour préparer les sections du diagramme circulaire
  List<PieChartSectionData> _obtenirSectionsDiagramme(List<Map<String, dynamic>> budgets, double totalDepenses) {
    // Calculer le total par catégorie
    Map<String, double> totauxCategories = {};
    
    for (var budget in budgets) {
      String categorie = budget["category"] ?? "Autre";
      double montant = (budget["montantDepense"] ?? 0.0).toDouble();
      
      if (totauxCategories.containsKey(categorie)) {
        totauxCategories[categorie] = totauxCategories[categorie]! + montant;
      } else {
        totauxCategories[categorie] = montant;
      }
    }
    
    // Mapping des couleurs par catégorie pour le diagramme
    Map<String, Color> couleursCategories = {
      "Alimentation": Colors.red,
      "Transport": Colors.blue,
      "Shopping": Colors.purple,
      "Logement": Colors.green,
      "Santé": Colors.cyan,
      "Education": Colors.orange,
      "Loisirs": Colors.pink,
      "Autre": Colors.grey,
    };
    
    List<PieChartSectionData> sections = [];
    
    // Créer une section pour chaque catégorie avec montant > 0
    totauxCategories.forEach((categorie, montant) {
      if (montant > 0) {
        double pourcentage = (montant / totalDepenses) * 100;
        
        sections.add(
          PieChartSectionData(
            color: couleursCategories[categorie] ?? Colors.grey,
            value: montant,
            title: '${pourcentage.toStringAsFixed(1)}%',
            radius: 60,
            titleStyle: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        );
      }
    });
    
    return sections;
  }

  // Méthode pour parser une date depuis le format string (JJ/MM/AAAA)
  DateTime? _parserDate(String? dateStr) {
    if (dateStr == null) return null;
    try {
      List<String> parties = dateStr.split('/');
      if (parties.length == 3) {
        return DateTime(
          int.parse(parties[2]), // Année
          int.parse(parties[1]), // Mois
          int.parse(parties[0]), // Jour
        );
      }
    } catch (e) {
      print("Erreur de parsing de date: $e");
    }
    return null;
  }

  // Méthode pour obtenir l'emoji d'une catégorie
  String _obtenirEmojiCategorie(String categorie) {
    switch (categorie) {
      case "Alimentation": return "🍎";
      case "Transport": return "🚌";
      case "Shopping": return "🛍️";
      case "Logement": return "🏠";
      case "Santé": return "⚕️";
      case "Education": return "🎓";
      case "Loisirs": return "🎮";
      default: return "❓";
    }
  }

  // Méthode pour obtenir la catégorie depuis une couleur
  String _obtenirCategorieParCouleur(Color couleur) {
    Map<Color, String> couleurVersCategorie = {
      Colors.red: "Alimentation",
      Colors.blue: "Transport",
      Colors.purple: "Shopping",
      Colors.green: "Logement",
      Colors.cyan: "Santé",
      Colors.orange: "Education",
      Colors.pink: "Loisirs",
      Colors.grey: "Autre",
    };
    return couleurVersCategorie[couleur] ?? "Autre";
  }

  // Widget pour construire un item d'amélioration dans la liste
  Widget _construireItemAmelioration(String texte) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(Icons.arrow_right, size: 16, color: Colors.grey),
          SizedBox(width: 8),
          Text(texte, style: TextStyle(color: Colors.grey[700])),
        ],
      ),
    );
  }
}