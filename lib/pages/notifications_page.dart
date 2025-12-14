/*import 'package:flutter/material.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage ({super.key});

  @override
  State<NotificationsPage > createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xFF482f66),
          leading:  GestureDetector(
            onTap: () {
              Navigator.pop(
                context,
                {},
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


        body: Center(
          child:Text(
                     "Cette fonctionalité n'est pas encore disponible 🙃",
                     style: TextStyle(
                       fontWeight: FontWeight.bold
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

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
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
          "Mes budgets",
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'Fortalesia',
          ),
        ),
        centerTitle: true,
      ),

      // Corps de la page
      body: Center(
        child: Text(
          "Cette fonctionnalité n'est pas encore disponible 🙃",
          style: TextStyle(
            fontWeight: FontWeight.bold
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














