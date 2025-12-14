/*import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class NoterApplication extends StatelessWidget {
  const NoterApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            backgroundColor: Color(0xFF482f66),
            leading:  GestureDetector(
              onTap: () {
                Navigator.pop(
                  context,
                );
              },
            child: Icon(Icons.arrow_back,color: Colors.white),   
            ),
            title: Text(
              "Noter LassiExpense",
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
            child:  SingleChildScrollView(
              child: Center(
                child: Container(
                  width: 700,        // large bloc centré (idéal web + mobile)
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start, // ALIGNER À GAUCHE
                    children: [
                      Text(
                        "Merci d’utiliser LassiExpense !\n"
                        "Votre avis est essentiel pour améliorer l’application et vous offrir une meilleure expérience de gestion de budget.\n"
                        "Prenez un instant pour donner une note et, si vous le souhaitez, écrire un commentaire ou une suggestion.\n"
                        "Vous pouvez :\n\n"
                        "⭐ Attribuer une note de 1 à 5 étoiles\n"
                        "✍️ Écrire un commentaire facultatif, par exemple :\n"
                        "une suggestion d'amélioration\n"
                        "une fonctionnalité que vous aimeriez voir\n"
                        "un problème que vous avez rencontré\n"
                        "un avis général\n"
                        "Chaque retour nous aide à rendre LassiExpense plus simple, plus clair et plus utile pour tous.\n"
                        "Merci pour votre contribution ! 🙏\n",
                        textAlign: TextAlign.left,
                        style: TextStyle(fontSize: 16,color: Colors.white,),
                      ),

                      SizedBox(height: 20),
                      Center(
                        child: RatingBar.builder(
                        initialRating: 0,
                        minRating: 1,
                        itemCount: 5,
                        allowHalfRating: false,
                        itemBuilder: (context, _) => Icon(Icons.star, color: Colors.amber),
                        onRatingUpdate: (rating) {},
                      ),
                      ),
                      

                      SizedBox(height: 20),

                      Center(
                        child: SizedBox(
                          width: 600, // <--- ICI largeur réduite
                          child: TextField(
                            maxLines: 6,
                            decoration: InputDecoration(
                              hintText: "Écrivez votre commentaire ou suggestion...",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              filled: true,
                              fillColor: Colors.white,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 20),

                      Center(
                        child: OutlinedButton(
                          onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content:
                                      Text("Votre avis a été envoyé avec succès ✅"),
                                  backgroundColor: const Color.fromARGB(255, 54, 244, 82),
                                ),
                              );
                          },
                          style: OutlinedButton.styleFrom(
                            backgroundColor: Color(0xFF612fcb),
                          ),
                          child: Text(
                            "Envoyer mon avis",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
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
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class NoterApplication extends StatelessWidget {
  const NoterApplication({super.key});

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
          "Noter LassiExpense",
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
        child: SingleChildScrollView(
          child: Center(
            child: Container(
              width: 700, // Largeur adaptée pour web et mobile
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Texte d'explication
                  Text(
                    "Merci d'utiliser LassiExpense !\n"
                    "Votre avis est essentiel pour améliorer l'application et vous offrir une meilleure expérience de gestion de budget.\n"
                    "Prenez un instant pour donner une note et, si vous le souhaitez, écrire un commentaire ou une suggestion.\n"
                    "Vous pouvez :\n\n"
                    "⭐ Attribuer une note de 1 à 5 étoiles\n"
                    "✍️ Écrire un commentaire facultatif, par exemple :\n"
                    "une suggestion d'amélioration\n"
                    "une fonctionnalité que vous aimeriez voir\n"
                    "un problème que vous avez rencontré\n"
                    "un avis général\n"
                    "Chaque retour nous aide à rendre LassiExpense plus simple, plus clair et plus utile pour tous.\n"
                    "Merci pour votre contribution ! 🙏\n",
                    textAlign: TextAlign.left,
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),

                  SizedBox(height: 20),
                  
                  // Barre de notation
                  Center(
                    child: RatingBar.builder(
                      initialRating: 0,
                      minRating: 1,
                      itemCount: 5,
                      allowHalfRating: false,
                      itemBuilder: (context, _) => Icon(Icons.star, color: Colors.amber),
                      onRatingUpdate: (rating) {
                        // Callback pour la mise à jour de la note
                      },
                    ),
                  ),

                  SizedBox(height: 20),

                  // Champ de commentaire
                  Center(
                    child: SizedBox(
                      width: 600,
                      child: TextField(
                        maxLines: 6,
                        decoration: InputDecoration(
                          hintText: "Écrivez votre commentaire ou suggestion...",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  // Bouton d'envoi
                  Center(
                    child: OutlinedButton(
                      onPressed: () {
                        // Afficher un message de confirmation
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Votre avis a été envoyé avec succès ✅"),
                            backgroundColor: const Color.fromARGB(255, 54, 244, 82),
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        backgroundColor: Color(0xFF612fcb),
                      ),
                      child: Text(
                        "Envoyer mon avis",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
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



