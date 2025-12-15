import 'package:flutter/foundation.dart';

class BudgetModel extends ChangeNotifier {
  // Liste privée des budgets
  final List<Map<String, dynamic>> _budgets = [];

  // Getter pour accéder à la liste des budgets (en lecture seule)
  List<Map<String, dynamic>> get budgets => List.from(_budgets);

  // Méthode pour ajouter un nouveau budget
  void addBudget(Map<String, dynamic> nouveauBudget) {
    _budgets.add(nouveauBudget);
    notifyListeners(); // Notifier les écouteurs du changement
  }

  // Méthode pour mettre à jour un budget existant
  void updateBudget(int index, Map<String, dynamic> budgetMisAJour) {
    // Vérifier que l'index est valide
    if (index >= 0 && index < _budgets.length) {
      _budgets[index] = budgetMisAJour;
      notifyListeners(); // Notifier les écouteurs du changement
    }
  }

  // Méthode pour supprimer un budget
  void deleteBudget(int index) {
    // Vérifier que l'index est valide
    if (index >= 0 && index < _budgets.length) {
      _budgets.removeAt(index);
      notifyListeners(); // Notifier les écouteurs du changement
    }
  }

  // Méthode pour vider la liste des budgets
  void clearBudgets() {
    _budgets.clear();
    notifyListeners(); // Notifier les écouteurs du changement
  }
}



