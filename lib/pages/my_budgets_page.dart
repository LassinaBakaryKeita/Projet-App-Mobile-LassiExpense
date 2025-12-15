import 'package:flutter/material.dart';
import 'package:lassi_expense/drawers_pages/dark_light.dart';
import 'package:provider/provider.dart';
import 'package:lassi_expense/drawers_pages/about_application.dart';
import 'package:lassi_expense/drawers_pages/noter_application.dart';
import 'package:lassi_expense/models/budget_model.dart';
import 'package:lassi_expense/models/user_model.dart';
import 'package:lassi_expense/pages/add_budget.dart';
import 'package:lassi_expense/pages/home_page.dart';
import 'package:lassi_expense/pages/notifications_page.dart';
import 'package:lassi_expense/pages/edit_budget_page.dart';

class MyBudgetsPage extends StatefulWidget {
  const MyBudgetsPage({super.key});

  @override
  State<MyBudgetsPage> createState() => _MyBudgetsPageState();
}

class _MyBudgetsPageState extends State<MyBudgetsPage> {
  // Variables pour le filtrage des budgets
  List<Map<String, dynamic>> budgetsFiltres = [];
  TextEditingController controleurRecherche = TextEditingController();
  String categorieSelectionnee = "Toutes les catégories";
  
  // Liste des catégories disponibles pour le filtrage
  List<String> categories = [
    "Toutes les catégories",
    "Alimentation",
    "Transport",
    "Shopping",
    "Logement",
    "Santé",
    "Education",
    "Loisirs",
    "Autre"
  ];

  @override
  void initState() {
    super.initState();
    // Ajout d'un listener pour filtrer les budgets à chaque changement de texte
    controleurRecherche.addListener(_filtrerBudgets);

    // Filtrage initial après le premier rendu
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _filtrerBudgets();
    });
  }

  @override
  void dispose() {
    // Nettoyage du controller pour éviter les fuites de mémoire
    controleurRecherche.dispose();
    super.dispose();
  }

  // Méthode privée pour filtrer les budgets selon les critères de recherche
  void _filtrerBudgets() {
    final modeleBudget = Provider.of<BudgetModel>(context, listen: false);
    final texteRecherche = controleurRecherche.text.toLowerCase();

    setState(() {
      budgetsFiltres = modeleBudget.budgets.where((budget) {
        final description = (budget["description"] ?? "").toString().toLowerCase();
        final correspondRecherche = texteRecherche.isEmpty || description.contains(texteRecherche);
        final correspondCategorie = categorieSelectionnee == "Toutes les catégories" ||
            budget["category"] == categorieSelectionnee;
        return correspondRecherche && correspondCategorie;
      }).toList();
    });
  }

  // Méthode pour changer la catégorie de filtrage
  void _changerCategorie(String nouvelleCategorie) {
    setState(() {
      categorieSelectionnee = nouvelleCategorie;
    });
    _filtrerBudgets();
  }

  // Méthode pour obtenir l'emoji correspondant à une catégorie
  String _obtenirEmojiCategorie(String categorie) {
    switch (categorie) {
      case "Alimentation":
        return "🍎";
      case "Transport":
        return "🚌";
      case "Shopping":
        return "🛍️";
      case "Logement":
        return "🏠";
      case "Santé":
        return "⚕️";
      case "Education":
        return "🎓";
      case "Loisirs":
        return "🎮";
      default:
        return "❓";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<BudgetModel>(
      builder: (context, modeleBudget, child) {
        return Scaffold(
          // AppBar avec titre et bouton de notifications
          appBar: AppBar(
            backgroundColor: Color(0xFF482f66),
            title: Text(
              "Mes budgets",
              style: TextStyle(color: Colors.white, fontFamily: 'Fortalesia'),
            ),
            centerTitle: true,
            actions: [
              // Bouton de notifications dans la barre d'application
              IconButton(
                icon: Icon(Icons.notifications, color: Colors.white),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => NotificationsPage()),
                  );
                },
              ),
            ],
          ),

          // Drawer de navigation latérale
          drawer: Consumer<AuthModel>(
            builder: (context, modeleAuth, child) {
              final utilisateur = modeleAuth.currentUser;
              
              return Drawer(
                backgroundColor: Color(0xFF482f66),
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    // En-tête du drawer avec informations utilisateur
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

                    // Option "Dark Mode / Light Mode" avec feedback tactile amélioré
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
            child: Column(
              children: [
                // Section de filtrage (recherche + catégories)
                Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Champ de recherche
                      TextField(
                        controller: controleurRecherche,
                        decoration: InputDecoration(
                          hintText: "Rechercher un budget...",
                          prefixIcon: Icon(Icons.search),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),

                      SizedBox(height: 12),

                      // Dropdown de sélection de catégorie
                       Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: categorieSelectionnee,
                            isExpanded: true,
                            items: categories.map((categorie) {
                              return DropdownMenuItem(
                                value: categorie,
                                child: Text(categorie),
                              );
                            }).toList(),
                            onChanged: (value) {
                              if (value != null) _changerCategorie(value);
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                      
                // Liste des budgets filtrés
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: _construireListeBudgets(modeleBudget),
                  ),
                ),
              ],
            ),
          ),

          // Bouton flottant pour ajouter un nouveau budget
          floatingActionButton: FloatingActionButton(
            onPressed: () async {
              // Navigation vers la page d'ajout de budget
              final nouvellesDonnees = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddBudget()),
              );

              // Ajout du nouveau budget si des données sont retournées
              if (nouvellesDonnees != null) {
                modeleBudget.addBudget(nouvellesDonnees);
                _filtrerBudgets();
              }
            },
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }

  // Méthode pour construire la liste des budgets filtrés
  Widget _construireListeBudgets(BudgetModel modeleBudget) {
    // Vérification si la liste filtrée est vide
    if (budgetsFiltres.isEmpty) {
      String message = "";
      
      // Détermination du message à afficher selon le contexte
      if (modeleBudget.budgets.isEmpty) {
        message = "Aucune dépense ajoutée";
      } else if (categorieSelectionnee != "Toutes les catégories" && controleurRecherche.text.isNotEmpty) {
        message = "Aucun budget de catégorie '$categorieSelectionnee' ne correspond à '${controleurRecherche.text}'";
      } else if (categorieSelectionnee != "Toutes les catégories") {
        message = "Aucun budget de catégorie '$categorieSelectionnee'";
      } else if (controleurRecherche.text.isNotEmpty) {
        message = "Aucun budget ne correspond à '${controleurRecherche.text}'";
      } else {
        message = "Aucune dépense ajoutée";
      }
      
      // Affichage d'un message quand aucun budget n'est trouvé
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 64,
              color: Colors.grey[400],
            ),
            SizedBox(height: 16),
            Text(
              message,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
            // Bouton pour réinitialiser les filtres si nécessaire
            if (categorieSelectionnee != "Toutes les catégories" || controleurRecherche.text.isNotEmpty)
              TextButton(
                onPressed: () {
                  setState(() {
                    categorieSelectionnee = "Toutes les catégories";
                    controleurRecherche.clear();
                    budgetsFiltres = List.from(modeleBudget.budgets);
                  });
                },
                child: Text("Réinitialiser les filtres"),
              ),
          ],
        ),
      );
    }

    // Construction de la liste des budgets filtrés
    return ListView.builder(
      itemCount: budgetsFiltres.length,
      itemBuilder: (context, index) {
        final budget = budgetsFiltres[index];
        final modeleBudget = Provider.of<BudgetModel>(context, listen: false);
        final indexOriginal = modeleBudget.budgets.indexOf(budget);

        // Carte cliquable pour chaque budget
        return GestureDetector(
          onTap: () async {
            // Navigation vers la page d'édition du budget
            final misAJour = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => EditBudgetPage(
                  budget: Map.from(budget),
                  index: indexOriginal,
                ),
              ),
            );

            // Traitement du résultat de l'édition
            if (misAJour == "delete") {
              modeleBudget.deleteBudget(indexOriginal);
              _filtrerBudgets();
            } else if (misAJour != null) {
              modeleBudget.updateBudget(indexOriginal, misAJour);
              _filtrerBudgets();
            }
          },

          // Conteneur pour afficher les informations du budget
          child: Container(
            padding: EdgeInsets.all(16),
            margin: EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Ligne supérieure avec description et montant total
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Partie gauche : icône et description
                    Row(
                      children: [
                        // Icône de catégorie avec emoji
                        Container(
                          padding: EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.orange.withAlpha(50),
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            _obtenirEmojiCategorie(budget["category"] ?? "Autre"),
                            style: TextStyle(fontSize: 20),
                          ),
                        ),
                        SizedBox(width: 12),
                        // Description et nombre de transactions
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              budget["description"] ?? "Pas de description",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2A1A42),
                              ),
                            ),
                            Text(
                              "${budget["transactions"]} transaction(s)",
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    // Montant total à droite
                    Text(
                      "${budget["montantTotal"]} DH",
                      style: TextStyle(
                        fontSize: 18,
                        color: Color(0xFFF9A825),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                // Ligne avec montants dépensés et restants
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${budget["montantDepense"]} DH dépensés",
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey,
                      ),
                    ),
                    Text(
                      "${budget["montantRestant"]} DH restants",
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                // Barre de progression visuelle
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: (budget["montantDepense"] ?? 0).toDouble() / (budget["montantTotal"] ?? 1).toDouble(),
                    minHeight: 10,
                    backgroundColor: Colors.grey[300],
                    valueColor: AlwaysStoppedAnimation(Colors.orange),
                  ),
                ),
                SizedBox(height: 8),
                // Date du budget
                Text(
                  "Date : ${budget["date"]}",
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}