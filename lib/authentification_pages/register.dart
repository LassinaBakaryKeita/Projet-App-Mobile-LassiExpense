/*import 'package:flutter/material.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xFF482f66),
          leading:  GestureDetector(
            onTap: () {
              Navigator.pop(
                context,{}
                //MaterialPageRoute(builder: (context) => MyBudgetsPage()),
              );
            },
           child: Icon(Icons.arrow_back,color: Colors.white),   
          ),/*Icon(Icons.arrow_back),*/
          title: Text(
            "Inscription",
            style: TextStyle(
                color: Colors.white,
                fontFamily: 'Fortalesia',
            ),
          ),

          centerTitle: true,
        ),


        body:SingleChildScrollView(
          child: Form(
           child:Center(
            child: SizedBox(width: 500,
                child: Column(
                  children: [
                    SizedBox(height: 15,),
                    Text("Bienvenu à nouveau sur votre application"),
                    SizedBox(height: 15,),
                    TextFormField(
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.account_circle),
                          hintText: "Entrez votre nom ici",
                          labelText: "Nom",
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
                        ),

                        keyboardType: TextInputType.text,
                    ),

                    SizedBox(height: 15,),

                    TextFormField(
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.account_circle),
                          hintText: "Entrez votre prénom ici",
                          labelText: "Prénom",
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
                        ),

                        keyboardType: TextInputType.text,
                    ),
                    
                    SizedBox(height: 15,),

                    TextFormField(
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.email),
                          hintText: "Entrez votre email ici",
                          labelText: "Email",
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
                        ),

                        keyboardType: TextInputType.emailAddress,
                    ),

                    SizedBox(height: 15,),

                    TextFormField(
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.lock),
                          hintText: "Entrez votre mot de passe ici",
                          labelText: "Mot de passe",
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
                        ),

                        keyboardType: TextInputType.visiblePassword,
                    ),

                    SizedBox(height: 15,),

                    TextFormField(
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.lock),
                          hintText: "Veuillez confirmer votre mot de passe ici",
                          labelText: "Confirmez mot de passe",
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
                        ),

                        keyboardType: TextInputType.visiblePassword,
                    ),

                    SizedBox(height: 15,),

                    ElevatedButton(
                      onPressed: (){},

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF612fcb),
                      ),

                       child: Text("S'inscrire", style: TextStyle(color: Colors.white),),

                    ),

                    Row(
                      children: [
                          Expanded(
                            child: Divider(thickness: 0.8,),
                          ),

                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text("Ou continuez  avec"),
                          ),

                          Expanded(
                            child: Divider(thickness: 0.9,),
                          ),
                      ],
                    ),

                    Image.asset("images/logo-google.jpeg",width: 100,height: 100,),
                  ],
                ),
              ),         
            ),
            
          ),
        ),

    );
  }
}*/




/*import 'package:flutter/material.dart';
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
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _prenomController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  
  bool _isLoading = false;
  String _errorMessage = '';

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;
    
    if (_passwordController.text != _confirmPasswordController.text) {
      setState(() {
        _errorMessage = 'Les mots de passe ne correspondent pas';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final authModel = Provider.of<AuthModel>(context, listen: false);
      
      await authModel.register(
        nom: _nomController.text.trim(),
        prenom: _prenomController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      // Redirection vers la page principale
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => MainNavigation()),
        (route) => false,
      );
      
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _nomController.dispose();
    _prenomController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.primaryColor,
        leading: GestureDetector(
          onTap: () => Navigator.pushReplacement(context,
                                      MaterialPageRoute(builder: (context)=>Homepage()),
                                      ),
          child: Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: Text(
          "Inscription",
          style: TextStyle(color: Colors.white, fontFamily: 'Fortalesia'),
        ),
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDarkMode ? [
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
                  SizedBox(height: 20),
                  Icon(
                    Icons.person_add,
                    size: 60,
                    color: Colors.white,
                  ),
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

                  if (_errorMessage.isNotEmpty)
                    Container(
                      padding: EdgeInsets.all(12),
                      margin: EdgeInsets.only(bottom: 20),
                      decoration: BoxDecoration(
                        color: Colors.red.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.red),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.error, color: Colors.red),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              _errorMessage,
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    ),

                  TextFormField(
                    controller: _nomController,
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
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Veuillez entrer votre nom';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15),

                  TextFormField(
                    controller: _prenomController,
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
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Veuillez entrer votre prénom';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15),

                  TextFormField(
                    controller: _emailController,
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
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Veuillez entrer votre email';
                      }
                      if (!value.contains('@')) {
                        return 'Email invalide';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15),

                  TextFormField(
                    controller: _passwordController,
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
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Veuillez entrer un mot de passe';
                      }
                      if (value.length < 6) {
                        return 'Le mot de passe doit contenir au moins 6 caractères';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15),

                  TextFormField(
                    controller: _confirmPasswordController,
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
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Veuillez confirmer votre mot de passe';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 30),

                  _isLoading
                      ? CircularProgressIndicator(color: Colors.white)
                      : ElevatedButton(
                          onPressed: _register,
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

                  SizedBox(height: 20),
                  Divider(color: Colors.white70),
                  SizedBox(height: 10),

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
                                                        MaterialPageRoute(builder: (context)=>LoginPage())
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
}*/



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
    final estModeSombre = theme.brightness == Brightness.dark;
    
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