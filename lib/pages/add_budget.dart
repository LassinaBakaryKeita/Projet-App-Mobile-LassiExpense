/*import 'package:flutter/material.dart';

class AddBudget extends StatefulWidget {
  const AddBudget({super.key});

  @override
  State<AddBudget> createState() => _AddBudgetState();

  
}

class _AddBudgetState extends State<AddBudget> {

  TextEditingController dateController = TextEditingController();
  TextEditingController descriptionController= TextEditingController();
  TextEditingController montantController= TextEditingController();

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


  
  String? selectedCategory;

  Future<void> _selectDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        dateController.text = "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
      });
    }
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
            "Mes budgets",
            style: TextStyle(
                color: Colors.white,
                fontFamily: 'Fortalesia',
            ),
          ),

          centerTitle: true,
        ),

      /*body: Container(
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
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.add, size: 40,color: Color(0xFF612fcb)),
            Text(
              "Ajouter une Dépense",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold,color: Colors.white),
            ),

            SizedBox(height: 20),

            TextFormField(
              controller: descriptionController,
              style: TextStyle(
                                color: Colors.white, 
                              ),
              decoration: InputDecoration(
                labelText: "Description",
                labelStyle: TextStyle(color: Colors.white),
                hintText: "Ex: Courses supermarché",
                hintStyle: TextStyle(color: Colors.white),
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            TextFormField(
              controller: montantController,
              style: TextStyle(
                                color: Colors.white, 
                              ),
              decoration: InputDecoration(
                labelText: "Montant (DH)",
                labelStyle: TextStyle(color: Colors.white),
                hintText: "0.00",
                hintStyle: TextStyle(color: Colors.white),
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),

            SizedBox(height: 15),

            TextFormField(
              controller: dateController,
               style: TextStyle(
                                color: Colors.white, 
                              ),
              readOnly: true,
              decoration: InputDecoration(
                labelText: "Date",
                labelStyle: TextStyle(color: Colors.white),
                border: OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: Icon(Icons.calendar_month,color: Colors.white,),
                  onPressed: _selectDate,
                ),
              ),
            ),

            SizedBox(height: 20),

            Text("Catégorie :", style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white)),

            SizedBox(height: 10),

            Wrap(
              spacing: 10,  // espace horizontal entre les elements 
              runSpacing: 10,   // espace vertical quand il y a retour à la ligne
              children: categories.map((cat) {
                return ChoiceChip(
                  selected: selectedCategory == cat["name"],
                  selectedColor: Color(0xFF612fcb),  // Couleur du chip sélectionné
                  backgroundColor: Colors.white, // Couleur du chip normal
          
                  label: Row(
                    mainAxisSize: MainAxisSize.min,
                
                    children: [
                      Icon(cat["icon"], size: 18,color: selectedCategory == cat["name"] ? Colors.white : Colors.black,),
                      SizedBox(width: 5,),
                      Text(cat["name"],style: TextStyle( color: selectedCategory == cat["name"] ? Colors.white : Colors.black,)),
                    ],
                  ),
                  onSelected: (value) {
                    setState(() {
                      selectedCategory = cat["name"];
                    });
                  },
                );
              }).toList(),
            ),


            SizedBox(height: 30),
            Center(
                      child:  OutlinedButton.icon(
            
                                              icon: Icon(Icons.save,color: Colors.white,),
                                              label: Text(
                                                          "Enregistrer la Dépense",
                                                          style: TextStyle(
                                                                          color: Colors.white,
                                                                          ),
                                                          ),
                                              style: OutlinedButton.styleFrom(
                                                  backgroundColor: Color(0xFF612fcb),
                                              ),

                                              onPressed: () {
                                                if (descriptionController.text.isEmpty ||
                                                    montantController.text.isEmpty ||
                                                    dateController.text.isEmpty ||
                                                    selectedCategory == null) {

                                                  ScaffoldMessenger.of(context).showSnackBar(
                                                    SnackBar(content: Text("Veuillez remplir tous les champs"),
                                                             backgroundColor: Colors.red,
                                                            )
                                                  );
                                                  return;

                                                
                                                }


                                                 if((double.tryParse(montantController.text) ?? 0)<=0){
                                                    ScaffoldMessenger.of(context).showSnackBar(
                                                      SnackBar(content: Text("Le montant '${(double.tryParse(montantController.text) ?? 0)}' doit être strictement positif"),
                                                              backgroundColor: Colors.red,
                                                              )
                                                    );
                                                    return;
                                                    
                                                 }


                                                Navigator.pop(context, {
                                                  "description": descriptionController.text,
                                                  "montantTotal": double.tryParse(montantController.text) ?? 0,
                                                  "montantRestant": double.tryParse(montantController.text) ?? 0,
                                                  "date": dateController.text,
                                                  "category": selectedCategory,
                                                  "montantDepense": 0,
                                                  "transactions": 0,
                                                });

                                              },
                                          )
                    
                  ),
          ],
        ),
      ),

      ),*/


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
        padding: const EdgeInsets.all(20.0),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: constraints.maxHeight,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Icon(Icons.add, size: 40, color: Color(0xFF612fcb)),

              SizedBox(height: 10),

              Text(
                "Ajouter une Dépense",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              SizedBox(height: 20),

              // Description
              TextFormField(
                controller: descriptionController,
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: "Description",
                  labelStyle: TextStyle(color: Colors.white),
                  hintText: "Ex: Courses supermarché",
                  hintStyle: TextStyle(color: Colors.white),
                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 15),

              // Montant
              TextFormField(
                controller: montantController,
                style: TextStyle(color: Colors.white),
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Montant (DH)",
                  labelStyle: TextStyle(color: Colors.white),
                  hintText: "0.00",
                  hintStyle: TextStyle(color: Colors.white),
                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 15),

              // Date
              TextFormField(
                controller: dateController,
                readOnly: true,
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: "Date",
                  labelStyle: TextStyle(color: Colors.white),
                  border: OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.calendar_month, color: Colors.white),
                    onPressed: _selectDate,
                  ),
                ),
              ),

              SizedBox(height: 20),

              Text(
                "Catégorie :",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              SizedBox(height: 10),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: categories.map((cat) {
                  return ChoiceChip(
                    selected: selectedCategory == cat["name"],
                    selectedColor: Color(0xFF612fcb),
                    backgroundColor: Colors.white,
                    label: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          cat["icon"],
                          size: 18,
                          color: selectedCategory == cat["name"]
                              ? Colors.white
                              : Colors.black,
                        ),
                        SizedBox(width: 5),
                        Text(
                          cat["name"],
                          style: TextStyle(
                            color: selectedCategory == cat["name"]
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                      ],
                    ),
                    onSelected: (value) {
                      setState(() {
                        selectedCategory = cat["name"];
                      });
                    },
                  );
                }).toList(),
              ),

              SizedBox(height: 30),

              Center(
                child: OutlinedButton.icon(
                  icon: Icon(Icons.save, color: Colors.white),
                  label: Text(
                    "Enregistrer la Dépense",
                    style: TextStyle(color: Colors.white),
                  ),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Color(0xFF612fcb),
                  ),
                  onPressed: () {
                    if (descriptionController.text.isEmpty ||
                        montantController.text.isEmpty ||
                        dateController.text.isEmpty ||
                        selectedCategory == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Veuillez remplir tous les champs"),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    double montant =
                        double.tryParse(montantController.text) ?? 0;

                    if (montant <= 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                              "Le montant '$montant' doit être strictement positif"),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    Navigator.pop(context, {
                      "description": descriptionController.text,
                      "montantTotal": montant,
                      "montantRestant": montant,
                      "date": dateController.text,
                      "category": selectedCategory,
                      "montantDepense": 0,
                      "transactions": 0,
                    });
                  },
                ),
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

class AddBudget extends StatefulWidget {
  const AddBudget({super.key});

  @override
  State<AddBudget> createState() => _AddBudgetState();
}

class _AddBudgetState extends State<AddBudget> {
  // Contrôleurs pour les champs de texte
  TextEditingController controleurDate = TextEditingController();
  TextEditingController controleurDescription = TextEditingController();
  TextEditingController controleurMontant = TextEditingController();

  // Liste des catégories disponibles avec icônes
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

  // Catégorie sélectionnée
  String? categorieSelectionnee;

  // Méthode pour sélectionner une date
  Future<void> _selectionnerDate() async {
    DateTime? dateSelectionnee = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (dateSelectionnee != null) {
      setState(() {
        controleurDate.text = "${dateSelectionnee.day}/${dateSelectionnee.month}/${dateSelectionnee.year}";
      });
    }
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
          "Ajouter un budget",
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
              padding: const EdgeInsets.all(20.0),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: contraintes.maxHeight,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Icône d'ajout
                    Icon(Icons.add, size: 40, color: Color(0xFF612fcb)),

                    SizedBox(height: 10),

                    // Titre de la page
                    Text(
                      "Ajouter une Dépense",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    SizedBox(height: 20),

                    // Champ de description
                    TextFormField(
                      controller: controleurDescription,
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: "Description",
                        labelStyle: TextStyle(color: Colors.white),
                        hintText: "Ex: Courses supermarché",
                        hintStyle: TextStyle(color: Colors.white),
                        border: OutlineInputBorder(),
                      ),
                    ),

                    SizedBox(height: 15),

                    // Champ de montant
                    TextFormField(
                      controller: controleurMontant,
                      style: TextStyle(color: Colors.white),
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Montant (DH)",
                        labelStyle: TextStyle(color: Colors.white),
                        hintText: "0.00",
                        hintStyle: TextStyle(color: Colors.white),
                        border: OutlineInputBorder(),
                      ),
                    ),

                    SizedBox(height: 15),

                    // Champ de date (lecture seule avec sélecteur)
                    TextFormField(
                      controller: controleurDate,
                      readOnly: true,
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: "Date",
                        labelStyle: TextStyle(color: Colors.white),
                        border: OutlineInputBorder(),
                        suffixIcon: IconButton(
                          icon: Icon(Icons.calendar_month, color: Colors.white),
                          onPressed: _selectionnerDate,
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    // Titre pour la sélection de catégorie
                    Text(
                      "Catégorie :",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    SizedBox(height: 10),

                    // Sélection de catégorie avec chips
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: categories.map((categorie) {
                        return ChoiceChip(
                          selected: categorieSelectionnee == categorie["name"],
                          selectedColor: Color(0xFF612fcb),
                          backgroundColor: Colors.white,
                          label: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                categorie["icon"],
                                size: 18,
                                color: categorieSelectionnee == categorie["name"]
                                    ? Colors.white
                                    : Colors.black,
                              ),
                              SizedBox(width: 5),
                              Text(
                                categorie["name"],
                                style: TextStyle(
                                  color: categorieSelectionnee == categorie["name"]
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                            ],
                          ),
                          onSelected: (valeur) {
                            setState(() {
                              categorieSelectionnee = categorie["name"];
                            });
                          },
                        );
                      }).toList(),
                    ),

                    SizedBox(height: 30),

                    // Bouton d'enregistrement
                    Center(
                      child: OutlinedButton.icon(
                        icon: Icon(Icons.save, color: Colors.white),
                        label: Text(
                          "Enregistrer la Dépense",
                          style: TextStyle(color: Colors.white),
                        ),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Color(0xFF612fcb),
                        ),
                        onPressed: () {
                          // Validation des champs obligatoires
                          if (controleurDescription.text.isEmpty ||
                              controleurMontant.text.isEmpty ||
                              controleurDate.text.isEmpty ||
                              categorieSelectionnee == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Veuillez remplir tous les champs"),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }

                          // Conversion et validation du montant
                          double montant = double.tryParse(controleurMontant.text) ?? 0;

                          if (montant <= 0) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Le montant '$montant' doit être strictement positif"),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }

                          // Retourner les données au parent
                          Navigator.pop(context, {
                            "description": controleurDescription.text,
                            "montantTotal": montant,
                            "montantRestant": montant,
                            "date": controleurDate.text,
                            "category": categorieSelectionnee,
                            "montantDepense": 0,
                            "transactions": 0,
                          });
                        },
                      ),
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