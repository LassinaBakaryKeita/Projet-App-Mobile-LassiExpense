import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lassi_expense/models/user_model.dart';

class UserDrawerHeader extends StatelessWidget {
  const UserDrawerHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final authModel = Provider.of<AuthModel>(context);
    final user = authModel.currentUser;
    final theme = Theme.of(context);
    
    return UserAccountsDrawerHeader(
      accountName: Text(
        user?.nomComplet ?? "Utilisateur",
        style: TextStyle(color: Colors.white),
      ),
      accountEmail: Text(
        user?.email ?? "Non connecté",
        style: TextStyle(color: Colors.white),
      ),
      currentAccountPicture: CircleAvatar(
        backgroundColor: Colors.white,
        child: Text(
          user?.initials ?? "U",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
      decoration: BoxDecoration(
        color: theme.primaryColor,
      ),
    );
  }
}