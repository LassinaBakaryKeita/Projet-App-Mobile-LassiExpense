import 'package:flutter/material.dart';
import 'package:lassi_expense/authentification_pages/login_page.dart';
import 'package:lassi_expense/pages/home_page.dart';
import 'package:provider/provider.dart';
import 'package:lassi_expense/models/user_model.dart';
import 'package:lassi_expense/pages/main_navigation.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  // Clé pour le formulaire
  final _formKey = GlobalKey<FormState>();
  
  // Contrôleurs pour les champs du formulaire
  final controleurNom = TextEditingController();
  final controleurPrenom = TextEditingController();
  final controleurEmail = TextEditingController();
  final controleurMotDePasse = TextEditingController();
  final controleurConfirmationMotDePasse = TextEditingController();
  
  // États pour le chargement et les erreurs
  bool chargementEnCours = false;
  String messageErreur = '';

  // Méthode pour traiter l'inscription
  Future<void> _inscrire() async {
    // Valider le formulaire
    if (!_formKey.currentState!.validate()) return;
    
    // Vérifier que les mots de passe correspondent
    if (controleurMotDePasse.text != controleurConfirmationMotDePasse.text) {
      setState(() {
        messageErreur = 'Les mots de passe ne correspondent pas';
      });
      return;
    }

    // Début du chargement
    setState(() {
      chargementEnCours = true;
      messageErreur = '';
    });

    try {
      // Récupérer le modèle d'authentification
      final modeleAuth = Provider.of<AuthModel>(context, listen: false);
      
      // Appeler la méthode d'inscription
      await modeleAuth.register(
        nom: controleurNom.text.trim(),
        prenom: controleurPrenom.text.trim(),
        email: controleurEmail.text.trim(),
        password: controleurMotDePasse.text,
      );

      // Redirection vers la page principale après inscription réussie
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => MainNavigation()),
        (route) => false,
      );
      
    } catch (e) {
      // Gérer les erreurs
      setState(() {
        messageErreur = e.toString();
      });
    } finally {
      // Fin du chargement
      setState(() {
        chargementEnCours = false;
      });
    }
  }

  @override
  void dispose() {
    // Nettoyer les contrôleurs
    controleurNom.dispose();
    controleurPrenom.dispose();
    controleurEmail.dispose();
    controleurMotDePasse.dispose();
    controleurConfirmationMotDePasse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    
    return Scaffold(
      // Barre d'application avec bouton retour
      appBar: AppBar(
        backgroundColor: theme.primaryColor,
        leading: GestureDetector(
          onTap: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Homepage()),
          ),
          child: Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: Text(
          "Inscription",
          style: TextStyle(color: Colors.white, fontFamily: 'Fortalesia'),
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
          child: Padding(
            padding: EdgeInsets.all(20.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // Icône d'inscription
                  SizedBox(height: 20),
                  Icon(
                    Icons.person_add,
                    size: 60,
                    color: Colors.white,
                  ),
                  
                  // Titre de la page
                  SizedBox(height: 10),
                  Text(
                    "Créez votre compte",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 30),

                  // Affichage des erreurs
                  if (messageErreur.isNotEmpty)
                    Container(
                      padding: EdgeInsets.all(12),
                      margin: EdgeInsets.only(bottom: 20),
                      decoration: BoxDecoration(
                        color: Colors.red.withAlpha(50),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.red),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.error, color: Colors.red),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              messageErreur,
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    ),

                  // Champ Nom
                  TextFormField(
                    controller: controleurNom,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: "Nom",
                      labelStyle: TextStyle(color: Colors.white70),
                      prefixIcon: Icon(Icons.person, color: Colors.white70),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.white70),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.white70),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.white),
                      ),
                    ),
                    validator: (valeur) {
                      if (valeur == null || valeur.isEmpty) {
                        return 'Veuillez entrer votre nom';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15),

                  // Champ Prénom
                  TextFormField(
                    controller: controleurPrenom,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: "Prénom",
                      labelStyle: TextStyle(color: Colors.white70),
                      prefixIcon: Icon(Icons.person_outline, color: Colors.white70),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.white70),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.white70),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.white),
                      ),
                    ),
                    validator: (valeur) {
                      if (valeur == null || valeur.isEmpty) {
                        return 'Veuillez entrer votre prénom';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15),

                  // Champ Email
                  TextFormField(
                    controller: controleurEmail,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: "Email",
                      labelStyle: TextStyle(color: Colors.white70),
                      prefixIcon: Icon(Icons.email, color: Colors.white70),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.white70),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.white70),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.white),
                      ),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (valeur) {
                      if (valeur == null || valeur.isEmpty) {
                        return 'Veuillez entrer votre email';
                      }
                      if (!valeur.contains('@')) {
                        return 'Email invalide';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15),

                  // Champ Mot de passe
                  TextFormField(
                    controller: controleurMotDePasse,
                    style: TextStyle(color: Colors.white),
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: "Mot de passe",
                      labelStyle: TextStyle(color: Colors.white70),
                      prefixIcon: Icon(Icons.lock, color: Colors.white70),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.white70),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.white70),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.white),
                      ),
                    ),
                    validator: (valeur) {
                      if (valeur == null || valeur.isEmpty) {
                        return 'Veuillez entrer un mot de passe';
                      }
                      if (valeur.length < 6) {
                        return 'Le mot de passe doit contenir au moins 6 caractères';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15),

                  // Champ Confirmation du mot de passe
                  TextFormField(
                    controller: controleurConfirmationMotDePasse,
                    style: TextStyle(color: Colors.white),
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: "Confirmer le mot de passe",
                      labelStyle: TextStyle(color: Colors.white70),
                      prefixIcon: Icon(Icons.lock_outline, color: Colors.white70),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.white70),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.white70),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.white),
                      ),
                    ),
                    validator: (valeur) {
                      if (valeur == null || valeur.isEmpty) {
                        return 'Veuillez confirmer votre mot de passe';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 30),

                  // Bouton d'inscription ou indicateur de chargement
                  chargementEnCours
                      ? CircularProgressIndicator(color: Colors.white)
                      : ElevatedButton(
                          onPressed: _inscrire,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF612fcb),
                            minimumSize: Size(double.infinity, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Text(
                            "S'inscrire",
                            style: TextStyle(fontSize: 18, color: Colors.white),
                          ),
                        ),

                  // Séparateur
                  SizedBox(height: 20),
                  Divider(color: Colors.white70),
                  SizedBox(height: 10),

                  // Lien vers la page de connexion
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Vous avez déjà un compte ? ",
                        style: TextStyle(color: Colors.white70),
                      ),
                      TextButton(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => LoginPage())
                        ),
                        child: Text(
                          "Connectez-vous",
                          style: TextStyle(
                            color: Color(0xFF9c7bda),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}