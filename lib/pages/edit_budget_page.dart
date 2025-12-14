/*import 'package:flutter/material.dart';

class EditBudgetPage extends StatefulWidget {
  final Map<String, dynamic> budget;
  final int index;

  const EditBudgetPage({super.key, required this.budget, required this.index});

  @override
  State<EditBudgetPage> createState() => _EditBudgetPageState();
}

class _EditBudgetPageState extends State<EditBudgetPage> {
  TextEditingController newDescription = TextEditingController();
  TextEditingController newMontantDepense = TextEditingController();
  TextEditingController newDate = TextEditingController();

   List<Map<String, dynamic>> categories = [
  {
    "name": "Alimentation",
    "icon": Icons.restaurant,      // icône nourriture
  },
  {
    "name": "Transport",
    "icon": Icons.directions_bus,  // icône bus
  },
  {
    "name": "Shopping",
    "icon": Icons.shopping_bag,    // icône shopping
  },
  {
    "name": "Logement",
    "icon": Icons.home,            // icône maison
  },
  
  {
    "name": "Santé",
    "icon": Icons.health_and_safety,      // icône santé
  },

  {
    "name": "Education",
    "icon": Icons.school,  // icône loisirs/gaming
  },
  {
    "name": "Loisirs",
    "icon": Icons.sports_esports,  // icône loisirs/gaming
  },

  {
    "name": "Autre",
    "icon": Icons.more_horiz,      // icône 3 points
  },
];

  String? newCategory;


  Future<void> _selectNewDate() async {
  DateTime? pickedDate = await showDatePicker(
    context: context,
    initialDate: DateTime.now(),
    firstDate: DateTime(2000),
    lastDate: DateTime(2100),
  );

  if (pickedDate != null) {
    setState(() {
      newDate.text = "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
    });
  }
}


  @override
  void initState() {
    super.initState();

    // Pré-remplir les champs
    newDescription.text = widget.budget["description"];
    newCategory = widget.budget["category"];
    newDate.text = widget.budget["date"];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Color(0xFF482f66),
          leading:  GestureDetector(
            onTap: () {
              Navigator.pop(
                context,{}
            
              );
            },
           child: Icon(Icons.arrow_back,color: Colors.white),   
          ),
          title: Text(
            "Modifier ma dépense",
            style: TextStyle(
                color: Colors.white,
                fontFamily: 'Fortalesia',
            ),
          ),

          centerTitle: true,
        ),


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
  child: LayoutBuilder(
    builder: (context, constraints) {
      return SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: constraints.maxHeight,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Icône de modification
              Icon(Icons.edit, size: 40, color: Color(0xFF612fcb)),

              SizedBox(height: 15),

              Text(
                "Modifier la dépense",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              SizedBox(height: 20),

              // Nouvelle description
              TextField(
                controller: newDescription,
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: "Nouvelle description",
                  labelStyle: TextStyle(color: Colors.white),
                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 15),

              // Nouvelle date
              TextField(
                controller: newDate,
                readOnly: true,
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: "Nouvelle date",
                  labelStyle: TextStyle(color: Colors.white),
                  border: OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.calendar_month, color: Colors.white),
                    onPressed: _selectNewDate,
                  ),
                ),
              ),

              SizedBox(height: 15),

              // Montant dépensé
              TextField(
                controller: newMontantDepense,
                keyboardType: TextInputType.number,
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: "Montant dépensé",
                  labelStyle: TextStyle(color: Colors.white),
                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 20),

              // Catégorie
              Text(
                "Nouvelle Catégorie :",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              SizedBox(height: 10),

              Wrap(
                spacing: 10,
                children: categories.map((cat) {
                  return ChoiceChip(
                    selected: newCategory == cat["name"],
                    selectedColor: Color(0xFF612fcb),
                    backgroundColor: Colors.white,
                    label: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          cat["icon"],
                          size: 18,
                          color: newCategory == cat["name"]
                              ? Colors.white
                              : Colors.black,
                        ),
                        SizedBox(width: 5),
                        Text(
                          cat["name"],
                          style: TextStyle(
                            color: newCategory == cat["name"]
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                      ],
                    ),
                    onSelected: (value) {
                      setState(() {
                        newCategory = cat["name"];
                      });
                    },
                  );
                }).toList(),
              ),

              SizedBox(height: 20),

              // Bouton Enregistrer
              ElevatedButton(
                onPressed: () {
                  widget.budget["description"] = newDescription.text;
                  widget.budget["date"] = newDate.text;
                  widget.budget["category"] = newCategory;

                  double nouvelleDepense =
                      double.tryParse(newMontantDepense.text) ?? 0;

                  double montantDepenseActuel =
                      (widget.budget["montantDepense"] ?? 0).toDouble();
                  double montantTotal =
                      (widget.budget["montantTotal"] ?? 0).toDouble();

                  if (nouvelleDepense < 0) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content:
                            Text("Le montant ne peut pas être négatif"),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  }

                  if (nouvelleDepense > 0) {
                    if (montantDepenseActuel + nouvelleDepense <=
                        montantTotal) {
                      widget.budget["montantDepense"] =
                          montantDepenseActuel + nouvelleDepense;

                      widget.budget["montantRestant"] =
                          montantTotal -
                              widget.budget["montantDepense"];

                      widget.budget["transactions"] =
                          (widget.budget["transactions"] ?? 0) + 1;
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                              "Erreur : Cette dépense dépasse le budget disponible !"),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }
                  }

                  Navigator.pop(context, widget.budget);
                },
                child: Text("Enregistrer la modification"),
              ),

              SizedBox(height: 20),

              // Bouton Supprimer
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  backgroundColor: Color(0xFFFFF9F7),
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: Text("Supprimer ?"),
                        content: Text(
                            "Voulez-vous vraiment supprimer cette dépense ?"),
                        actions: [
                          TextButton(
                            onPressed: () =>
                                Navigator.pop(context),
                            child: Text("Non"),
                          ),
                          TextButton(
                            onPressed: () =>
                                Navigator.pop(context, "delete"),
                            child: Text("Oui"),
                          ),
                        ],
                      );
                    },
                  ).then((value) {
                    if (value == "delete") {
                      Navigator.pop(context, "delete");
                    }
                  });
                },
                child: Text("Supprimer la dépense"),
              ),
            ],
          ),
        ),
      );
    },
  ),
),

                
        
        
     
     
      bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Color(0xFF482f66),
          items:[
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Acceuil"
            ),

            BottomNavigationBarItem(
             // icon:Text("💰"), /*Icon(Icons.expense)*/ /*Image.asset("images/logo-budget.png",width: 15,height: 15,),*/
             icon: Icon(Icons.attach_money),
             label: "Mes budgets"
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_customize_outlined),
              label: "Tableau de Bord"
            ),
            
          ],
           selectedItemColor: Colors.green,      // couleur de l'onglet actif
           unselectedItemColor: Colors.grey, 

          ),
    );
  }
}*/




import 'package:flutter/material.dart';

class EditBudgetPage extends StatefulWidget {
  final Map<String, dynamic> budget;
  final int index;

  const EditBudgetPage({super.key, required this.budget, required this.index});

  @override
  State<EditBudgetPage> createState() => _EditBudgetPageState();
}

class _EditBudgetPageState extends State<EditBudgetPage> {
  // Contrôleurs pour les champs de modification
  TextEditingController controleurNouvelleDescription = TextEditingController();
  TextEditingController controleurNouveauMontantDepense = TextEditingController();
  TextEditingController controleurNouvelleDate = TextEditingController();

  // Liste des catégories disponibles
  List<Map<String, dynamic>> categories = [
    {"name": "Alimentation", "icon": Icons.restaurant},
    {"name": "Transport", "icon": Icons.directions_bus},
    {"name": "Shopping", "icon": Icons.shopping_bag},
    {"name": "Logement", "icon": Icons.home},
    {"name": "Santé", "icon": Icons.health_and_safety},
    {"name": "Education", "icon": Icons.school},
    {"name": "Loisirs", "icon": Icons.sports_esports},
    {"name": "Autre", "icon": Icons.more_horiz},
  ];

  // Nouvelle catégorie sélectionnée
  String? nouvelleCategorie;

  // Méthode pour sélectionner une nouvelle date
  Future<void> _selectionnerNouvelleDate() async {
    DateTime? dateSelectionnee = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (dateSelectionnee != null) {
      setState(() {
        controleurNouvelleDate.text = "${dateSelectionnee.day}/${dateSelectionnee.month}/${dateSelectionnee.year}";
      });
    }
  }

  @override
  void initState() {
    super.initState();

    // Pré-remplir les champs avec les données existantes
    controleurNouvelleDescription.text = widget.budget["description"];
    nouvelleCategorie = widget.budget["category"];
    controleurNouvelleDate.text = widget.budget["date"];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barre d'application avec bouton retour
      appBar: AppBar(
        backgroundColor: Color(0xFF482f66),
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context, {});
          },
          child: Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: Text(
          "Modifier ma dépense",
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'Fortalesia',
          ),
        ),
        centerTitle: true,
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
        child: LayoutBuilder(
          builder: (context, contraintes) {
            return SingleChildScrollView(
              padding: EdgeInsets.all(20),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: contraintes.maxHeight,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Icône d'édition
                    Icon(Icons.edit, size: 40, color: Color(0xFF612fcb)),

                    SizedBox(height: 15),

                    // Titre de la page
                    Text(
                      "Modifier la dépense",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    SizedBox(height: 20),

                    // Champ de nouvelle description
                    TextField(
                      controller: controleurNouvelleDescription,
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: "Nouvelle description",
                        labelStyle: TextStyle(color: Colors.white),
                        border: OutlineInputBorder(),
                      ),
                    ),

                    SizedBox(height: 15),

                    // Champ de nouvelle date
                    TextField(
                      controller: controleurNouvelleDate,
                      readOnly: true,
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: "Nouvelle date",
                        labelStyle: TextStyle(color: Colors.white),
                        border: OutlineInputBorder(),
                        suffixIcon: IconButton(
                          icon: Icon(Icons.calendar_month, color: Colors.white),
                          onPressed: _selectionnerNouvelleDate,
                        ),
                      ),
                    ),

                    SizedBox(height: 15),

                    // Champ de montant dépensé
                    TextField(
                      controller: controleurNouveauMontantDepense,
                      keyboardType: TextInputType.number,
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: "Montant dépensé",
                        labelStyle: TextStyle(color: Colors.white),
                        border: OutlineInputBorder(),
                      ),
                    ),

                    SizedBox(height: 20),

                    // Titre pour la sélection de catégorie
                    Text(
                      "Nouvelle Catégorie :",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    SizedBox(height: 10),

                    // Sélection de nouvelle catégorie avec chips
                    Wrap(
                      spacing: 10,
                      children: categories.map((categorie) {
                        return ChoiceChip(
                          selected: nouvelleCategorie == categorie["name"],
                          selectedColor: Color(0xFF612fcb),
                          backgroundColor: Colors.white,
                          label: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                categorie["icon"],
                                size: 18,
                                color: nouvelleCategorie == categorie["name"]
                                    ? Colors.white
                                    : Colors.black,
                              ),
                              SizedBox(width: 5),
                              Text(
                                categorie["name"],
                                style: TextStyle(
                                  color: nouvelleCategorie == categorie["name"]
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                            ],
                          ),
                          onSelected: (valeur) {
                            setState(() {
                              nouvelleCategorie = categorie["name"];
                            });
                          },
                        );
                      }).toList(),
                    ),

                    SizedBox(height: 20),

                    // Bouton Enregistrer les modifications
                    ElevatedButton(
                      onPressed: () {
                        // Mettre à jour les données du budget
                        widget.budget["description"] = controleurNouvelleDescription.text;
                        widget.budget["date"] = controleurNouvelleDate.text;
                        widget.budget["category"] = nouvelleCategorie;

                        // Convertir le montant dépensé
                        double nouvelleDepense = double.tryParse(controleurNouveauMontantDepense.text) ?? 0;

                        // Récupérer les montants actuels
                        double montantDepenseActuel = (widget.budget["montantDepense"] ?? 0).toDouble();
                        double montantTotal = (widget.budget["montantTotal"] ?? 0).toDouble();

                        // Validation du montant (ne peut pas être négatif)
                        if (nouvelleDepense < 0) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Le montant ne peut pas être négatif"),
                              backgroundColor: Colors.red,
                            ),
                          );
                          return;
                        }

                        // Ajouter la nouvelle dépense si > 0
                        if (nouvelleDepense > 0) {
                          // Vérifier que la nouvelle dépense ne dépasse pas le budget total
                          if (montantDepenseActuel + nouvelleDepense <= montantTotal) {
                            // Mettre à jour les montants
                            widget.budget["montantDepense"] = montantDepenseActuel + nouvelleDepense;
                            widget.budget["montantRestant"] = montantTotal - widget.budget["montantDepense"];
                            widget.budget["transactions"] = (widget.budget["transactions"] ?? 0) + 1;
                          } else {
                            // Message d'erreur si dépasse le budget
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Erreur : Cette dépense dépasse le budget disponible !"),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }
                        }

                        // Retourner au parent avec les données mises à jour
                        Navigator.pop(context, widget.budget);
                      },
                      child: Text("Enregistrer la modification"),
                    ),

                    SizedBox(height: 20),

                    // Bouton Supprimer la dépense
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                        backgroundColor: Color(0xFFFFF9F7),
                      ),
                      onPressed: () {
                        // Afficher une boîte de dialogue de confirmation
                        showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              title: Text("Supprimer ?"),
                              content: Text("Voulez-vous vraiment supprimer cette dépense ?"),
                              actions: [
                                // Bouton Non
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: Text("Non"),
                                ),
                                // Bouton Oui
                                TextButton(
                                  onPressed: () => Navigator.pop(context, "delete"),
                                  child: Text("Oui"),
                                ),
                              ],
                            );
                          },
                        ).then((valeur) {
                          // Si l'utilisateur confirme la suppression
                          if (valeur == "delete") {
                            Navigator.pop(context, "delete");
                          }
                        });
                      },
                      child: Text("Supprimer la dépense"),
                    ),
                  ],
                ),
              ),
            );
          },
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
