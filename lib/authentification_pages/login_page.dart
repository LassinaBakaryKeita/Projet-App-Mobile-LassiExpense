import 'package:flutter/material.dart';
import 'package:lassi_expense/pages/home_page.dart';
import 'package:provider/provider.dart';
import 'package:lassi_expense/models/user_model.dart';
import 'package:lassi_expense/authentification_pages/register.dart';
import 'package:lassi_expense/pages/main_navigation.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Clé pour le formulaire de connexion
  final _formKey = GlobalKey<FormState>();
  
  // Contrôleurs pour les champs email et mot de passe
  final controleurEmail = TextEditingController();
  final controleurMotDePasse = TextEditingController();
  
  // États pour gérer le chargement, les erreurs et la visibilité du mot de passe
  bool chargementEnCours = false;
  String messageErreur = '';
  bool motDePasseMasque = true;

  // Méthode pour traiter la connexion
  Future<void> _connecter() async {
    // Valider le formulaire avant de procéder
    if (!_formKey.currentState!.validate()) return;

    // Début du chargement
    setState(() {
      chargementEnCours = true;
      messageErreur = '';
    });

    try {
      // Récupérer le modèle d'authentification
      final modeleAuth = Provider.of<AuthModel>(context, listen: false);
      
      // Appeler la méthode de connexion
      final succes = await modeleAuth.login(
        controleurEmail.text.trim(),
        controleurMotDePasse.text,
      );

      // Si connexion réussie, rediriger vers la page principale
      if (succes) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => MainNavigation()),
          (route) => false,
        );
      } else {
        // Afficher un message d'erreur si échec
        setState(() {
          messageErreur = 'Email ou mot de passe incorrect';
        });
      }
    } catch (e) {
      // Gérer les erreurs générales
      setState(() {
        messageErreur = 'Une erreur est survenue: ${e.toString()}';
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
    // Nettoyer les contrôleurs pour éviter les fuites de mémoire
    controleurEmail.dispose();
    controleurMotDePasse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final estModeSombre = theme.brightness == Brightness.dark;
    
    return Scaffold(
      // Barre d'application avec bouton retour
      appBar: AppBar(
        backgroundColor: theme.primaryColor,
        leading: GestureDetector(
          onTap: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Homepage())
          ),
          child: Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: Text(
          "Connexion",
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
            colors: estModeSombre ? [
              Color(0xFF0F0F1E),
              Color(0xFF1A1A2E),
              Color(0xFF2D2D44),
            ] : [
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
                  // Icône et titre de bienvenue
                  SizedBox(height: 40),
                  Icon(
                    Icons.account_circle,
                    size: 80,
                    color: Colors.white,
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Bienvenue à nouveau",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Connectez-vous à votre compte",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 40),

                  // Affichage des messages d'erreur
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
                  SizedBox(height: 20),

                  // Champ Mot de passe avec bouton de visibilité
                  TextFormField(
                    controller: controleurMotDePasse,
                    style: TextStyle(color: Colors.white),
                    obscureText: motDePasseMasque,
                    decoration: InputDecoration(
                      labelText: "Mot de passe",
                      labelStyle: TextStyle(color: Colors.white70),
                      prefixIcon: Icon(Icons.lock, color: Colors.white70),
                      suffixIcon: IconButton(
                        icon: Icon(
                          motDePasseMasque ? Icons.visibility : Icons.visibility_off,
                          color: Colors.white70,
                        ),
                        onPressed: () {
                          setState(() {
                            motDePasseMasque = !motDePasseMasque;
                          });
                        },
                      ),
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
                        return 'Veuillez entrer votre mot de passe';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),

                  // Lien "Mot de passe oublié"
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Fonctionnalité à venir'),
                            backgroundColor: Colors.blue,
                          ),
                        );
                      },
                      child: Text(
                        "Mot de passe oublié ?",
                        style: TextStyle(color: Color(0xFF9c7bda)),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),

                  // Bouton de connexion ou indicateur de chargement
                  chargementEnCours
                      ? CircularProgressIndicator(color: Colors.white)
                      : ElevatedButton(
                          onPressed: _connecter,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF612fcb),
                            minimumSize: Size(double.infinity, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Text(
                            "Se connecter",
                            style: TextStyle(fontSize: 18, color: Colors.white),
                          ),
                        ),

                  // Séparateur "Ou continuez avec"
                  SizedBox(height: 30),
                  Row(
                    children: [
                      Expanded(child: Divider(color: Colors.white70, thickness: 0.8)),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15),
                        child: Text(
                          "Ou continuez avec",
                          style: TextStyle(color: Colors.white70),
                        ),
                      ),
                      Expanded(child: Divider(color: Colors.white70, thickness: 0.8)),
                    ],
                  ),
                  SizedBox(height: 20),

                  // Bouton Google (version simple)
                  OutlinedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Connexion Google à venir'),
                          backgroundColor: Colors.blue,
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.white70),
                      minimumSize: Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "images/logo-google.jpeg",
                          width: 24,
                          height: 24,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(Icons.g_mobiledata, color: Colors.white);
                          },
                        ),
                        SizedBox(width: 10),
                        Text(
                          "Continuer avec Google",
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 30),

                  // Lien vers la page d'inscription
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Pas encore inscrit ? ",
                        style: TextStyle(color: Colors.white70),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Register()),
                          );
                        },
                        child: Text(
                          "Inscrivez-vous",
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



