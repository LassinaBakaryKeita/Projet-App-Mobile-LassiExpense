
/*import 'package:flutter/material.dart';
//import 'package:provider/provider.dart';
//import 'package:lassi_expense/models/user_model.dart';
import 'package:lassi_expense/authentification_pages/login_page.dart';
import 'package:lassi_expense/authentification_pages/register.dart';*/

/*class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.primaryColor,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                backgroundColor: Color(0xFF9c7bda),
                minimumSize: Size(80, 40),
              ),
              child: Text(
                "S'inscrire",
                style: TextStyle(color: Colors.white),
              ),
              onPressed: () {
                Navigator.push(
                  context, 
                  MaterialPageRoute(builder: (context) => Register())
                );
              },
            ),

            Text(
              "LassiExpense",
              style: TextStyle(
                color: Colors.white,
                fontFamily: 'Fortalesia',
              ),
            ),

            OutlinedButton(
              style: OutlinedButton.styleFrom(
                backgroundColor: Color(0xFF332b3f),
                minimumSize: Size(80, 40),
              ),
              child: Text(
                "Se connecter",
                style: TextStyle(color: Colors.white),
              ),
              onPressed: () {
                Navigator.push(
                  context, 
                  MaterialPageRoute(builder: (context) => LoginPage())
                );
              },
            ),
          ],
        ),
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
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Bienvenue sur LassiExpense, votre assistant personnel de gestion de budget.\n"
                "Suivez vos dépenses, organisez vos catégories et gardez le contrôle total sur vos finances du quotidien.\n\n"
                "Avec LassiExpense, vous pouvez :\n\n"
                "✅ Ajouter et gérer vos dépenses en quelques secondes\n"
                "✅ Visualiser où part votre argent\n"
                "✅ Consulter des statistiques claires et récentes\n"
                "✅ Optimiser votre budget mois après mois\n\n"
                "Prenez les bonnes décisions financières, simplement.",
                style: TextStyle(color: Colors.white),
              ),

              SizedBox(height: 40),

              Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.account_balance_wallet,
                      size: 100,
                      color: Colors.white,
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Commencez votre voyage financier",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Inscrivez-vous gratuitement dès maintenant",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context, 
                              MaterialPageRoute(builder: (context) => Register())
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF9c7bda),
                            padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                          ),
                          child: Text(
                            "S'inscrire",
                            style: TextStyle(fontSize: 18),
                          ),
                        ),
                        SizedBox(width: 20),
                        OutlinedButton(
                          onPressed: () {
                            Navigator.push(
                              context, 
                              MaterialPageRoute(builder: (context) => LoginPage())
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: Colors.white),
                            padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                          ),
                          child: Text(
                            "Se connecter",
                            style: TextStyle(color: Colors.white, fontSize: 18),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),


              SizedBox(height: 20),

                     //Alimentation
                      Container(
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
                            // Ligne du haut : icône + Alimentation + montant 500€
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: Colors.orange.withValues(alpha:0.2),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Text("🍎", style: TextStyle(fontSize: 20)),
                                    ),
                                    SizedBox(width: 12),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Alimentation",
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF2A1A42),
                                          ),
                                        ),
                                        Text(
                                          "3 transaction(s)",
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),

                                Text(
                                  "500 DH",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Color(0xFFF9A825),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 16),

                            // Ligne des dépensés / restants
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("80 DH dépensés", style: TextStyle(color: Colors.grey[700])),
                                Text("420 DH restants", style: TextStyle(color: Colors.grey[700])),
                              ],
                            ),

                            SizedBox(height: 12),

                            // Barre de progression simple
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: LinearProgressIndicator(
                                value: 0.16, // 80 / 500 = 16%
                                minHeight: 10,
                                backgroundColor: Colors.grey[300],
                                valueColor: AlwaysStoppedAnimation(Colors.orange),
                              ),
                            ),
                          ],
                        ),
                      ),

                      //Santé 
                      Container(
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
                            // Ligne du haut : icône + Alimentation + montant 500€
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: Colors.orange.withValues(alpha: 0.2),
                                        shape: BoxShape.circle,
                                      ),
                                      child: /*Image.asset("images/logo-health.png",width: 20,height: 20,),*/Text("🩺", style: TextStyle(fontSize: 20)),
                                    ),
                                    SizedBox(width: 12),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Santé",
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF2A1A42),
                                          ),
                                        ),
                                        Text(
                                          "5 transaction(s)",
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),

                                Text(
                                  "675 DH",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Color(0xFFF9A825),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 16),

                            // Ligne des dépensés / restants
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("600 DH dépensés", style: TextStyle(color: Colors.grey[700])),
                                Text("75 DH restants", style: TextStyle(color: Colors.grey[700])),
                              ],
                            ),

                            SizedBox(height: 12),

                            // Barre de progression simple
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: LinearProgressIndicator(
                                value: 0.88, // 80 / 500 = 16%
                                minHeight: 10,
                                backgroundColor: Colors.grey[300],
                                valueColor: AlwaysStoppedAnimation(Colors.orange),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Education
                      Container(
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
                            // Ligne du haut : icône + Alimentation + montant 500€
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: Colors.orange.withValues(alpha: 0.2),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Text("📚", style: TextStyle(fontSize: 20)),
                                    ),
                                    SizedBox(width: 12),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Education",
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF2A1A42),
                                          ),
                                        ),
                                        Text(
                                          "10 transaction(s)",
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),

                                Text(
                                  "1000 DH",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Color(0xFFF9A825),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 16),

                            // Ligne des dépensés / restants
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("1000 DH dépensés", style: TextStyle(color: Colors.grey[700])),
                                Text("0 DH restants", style: TextStyle(color: Colors.grey[700])),
                              ],
                            ),

                            SizedBox(height: 12),

                            // Barre de progression simple
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: LinearProgressIndicator(
                                value: 1.0, // 80 / 500 = 16%
                                minHeight: 10,
                                backgroundColor: Colors.grey[300],
                                valueColor: AlwaysStoppedAnimation(Colors.orange),
                              ),
                            ),
                          ],
                        ),
                      ),

                      
                      //Transport
                      Container(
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
                            // Ligne du haut : icône + Alimentation + montant 500€
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: Colors.orange.withValues(alpha: 0.2),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Text("🚗", style: TextStyle(fontSize: 20)),
                                    ),
                                    SizedBox(width: 12),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Transport",
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF2A1A42),
                                          ),
                                        ),
                                        Text(
                                          "1 transaction(s)",
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),

                                Text(
                                  "200 DH",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Color(0xFFF9A825),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 16),

                            // Ligne des dépensés / restants
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("0 DH dépensés", style: TextStyle(color: Colors.grey[700])),
                                Text("200 DH restants", style: TextStyle(color: Colors.grey[700])),
                              ],
                            ),

                            SizedBox(height: 12),

                            // Barre de progression simple
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: LinearProgressIndicator(
                                value: 0.0, // 80 / 500 = 16%
                                minHeight: 10,
                                backgroundColor: Colors.grey[300],
                                valueColor: AlwaysStoppedAnimation(Colors.orange),
                              ),
                            ),
                          ],
                        ),
                      ),
            ],
          ),
        ),
      ),
    );
  }
}*/












import 'package:flutter/material.dart';
import 'package:lassi_expense/authentification_pages/login_page.dart';
import 'package:lassi_expense/authentification_pages/register.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.primaryColor,
        title: Text(
                      "LassiExpense",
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
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Bienvenue sur LassiExpense, votre assistant personnel de gestion de budget.\n"
                "Suivez vos dépenses, organisez vos catégories et gardez le contrôle total sur vos finances du quotidien.\n\n"
                "Avec LassiExpense, vous pouvez :\n\n"
                "✅ Ajouter et gérer vos dépenses en quelques secondes\n"
                "✅ Visualiser où part votre argent\n"
                "✅ Consulter des statistiques claires et récentes\n"
                "✅ Optimiser votre budget mois après mois\n\n"
                "Prenez les bonnes décisions financières, simplement.",
                style: TextStyle(color: Colors.white),
              ),

              SizedBox(height: 40),

              Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.account_balance_wallet,
                      size: 100,
                      color: Colors.white,
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Commencez votre voyage financier",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Inscrivez-vous gratuitement dès maintenant",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context, 
                              MaterialPageRoute(builder: (context) => Register())
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF9c7bda),
                            padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                          ),
                          child: Text(
                            "S'inscrire",
                            style: TextStyle(fontSize: 18),
                          ),
                        ),
                        SizedBox(width: 20),
                        OutlinedButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context, 
                              MaterialPageRoute(builder: (context) => LoginPage())
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: Colors.white),
                            padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                          ),
                          child: Text(
                            "Se connecter",
                            style: TextStyle(color: Colors.white, fontSize: 18),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              // Exemple de budget : Alimentation
              Container(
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.orange.withAlpha(50),
                                shape: BoxShape.circle,
                              ),
                              child: Text("🍎", style: TextStyle(fontSize: 20)),
                            ),
                            SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Alimentation",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF2A1A42),
                                  ),
                                ),
                                Text(
                                  "3 transaction(s)",
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Text(
                          "500 DH",
                          style: TextStyle(
                            fontSize: 18,
                            color: Color(0xFFF9A825),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("80 DH dépensés", style: TextStyle(color: Colors.grey[700])),
                        Text("420 DH restants", style: TextStyle(color: Colors.grey[700])),
                      ],
                    ),
                    SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: 0.16,
                        minHeight: 10,
                        backgroundColor: Colors.grey[300],
                        valueColor: AlwaysStoppedAnimation(Colors.orange),
                      ),
                    ),
                  ],
                ),
              ),

              // Exemple de budget : Santé
              Container(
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.orange.withAlpha(50),
                                shape: BoxShape.circle,
                              ),
                              child: Text("🩺", style: TextStyle(fontSize: 20)),
                            ),
                            SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Santé",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF2A1A42),
                                  ),
                                ),
                                Text(
                                  "5 transaction(s)",
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Text(
                          "675 DH",
                          style: TextStyle(
                            fontSize: 18,
                            color: Color(0xFFF9A825),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("600 DH dépensés", style: TextStyle(color: Colors.grey[700])),
                        Text("75 DH restants", style: TextStyle(color: Colors.grey[700])),
                      ],
                    ),
                    SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: 0.88,
                        minHeight: 10,
                        backgroundColor: Colors.grey[300],
                        valueColor: AlwaysStoppedAnimation(Colors.orange),
                      ),
                    ),
                  ],
                ),
              ),

              // Exemple de budget : Education
              Container(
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.orange.withAlpha(50),
                                shape: BoxShape.circle,
                              ),
                              child: Text("📚", style: TextStyle(fontSize: 20)),
                            ),
                            SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Education",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF2A1A42),
                                  ),
                                ),
                                Text(
                                  "10 transaction(s)",
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Text(
                          "1000 DH",
                          style: TextStyle(
                            fontSize: 18,
                            color: Color(0xFFF9A825),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("1000 DH dépensés", style: TextStyle(color: Colors.grey[700])),
                        Text("0 DH restants", style: TextStyle(color: Colors.grey[700])),
                      ],
                    ),
                    SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: 1.0,
                        minHeight: 10,
                        backgroundColor: Colors.grey[300],
                        valueColor: AlwaysStoppedAnimation(Colors.orange),
                      ),
                    ),
                  ],
                ),
              ),

              // Exemple de budget : Transport
              Container(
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.orange.withAlpha(50),
                                shape: BoxShape.circle,
                              ),
                              child: Text("🚗", style: TextStyle(fontSize: 20)),
                            ),
                            SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Transport",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF2A1A42),
                                  ),
                                ),
                                Text(
                                  "1 transaction(s)",
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Text(
                          "200 DH",
                          style: TextStyle(
                            fontSize: 18,
                            color: Color(0xFFF9A825),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("0 DH dépensés", style: TextStyle(color: Colors.grey[700])),
                        Text("200 DH restants", style: TextStyle(color: Colors.grey[700])),
                      ],
                    ),
                    SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: 0.0,
                        minHeight: 10,
                        backgroundColor: Colors.grey[300],
                        valueColor: AlwaysStoppedAnimation(Colors.orange),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}