# Application de Gestion de Budget - LassiExpense

Bienvenue sur **LassiExpense**, votre assistant personnel de gestion de budget. Développée avec **Flutter** et **Dart**, cette application mobile permet aux utilisateurs de suivre leurs dépenses, gérer leurs budgets par catégories et visualiser leurs finances grâce à des tableaux de bord interactifs.

## 📱 Description du projet

LassiExpense est une application mobile complète qui aide les utilisateurs à gérer leurs finances quotidiennes. L'application permet d'ajouter des dépenses, de les organiser par catégories, de visualiser des statistiques détaillées et de suivre l'évolution du budget grâce à des graphiques interactifs.

## 📱 Fonctionnalités principales

### 1. **Authentification Utilisateur**
- Inscription avec nom, prénom, email et mot de passe
- Connexion sécurisée avec persistance de session
- Gestion du profil utilisateur avec avatar personnalisé
- Déconnexion sécurisée

### 2. **Gestion des Dépenses**
- Ajout de dépenses avec description, montant, date et catégorie
- 8 catégories prédéfinies avec icônes personnalisées
- Modification et suppression des dépenses existantes
- Filtrage par catégorie et recherche par description
- Calcul automatique des montants restants

### 3. **Tableau de Bord Interactif**
- Vue d'ensemble des finances avec total des dépenses
- Graphique circulaire (Pie Chart) de répartition par catégorie
- Liste des dépenses récentes
- Statistiques détaillées avec animations

### 4. **Navigation et Interface**
- Navigation par onglets (Bottom Navigation Bar)
- Drawer personnalisé avec informations utilisateur
- Thème violet moderne avec dégradés
- Interface responsive adaptée mobile/tablette

## 📁 Architecture du projet

```
lassi_expense/
├── main.dart                    # Point d'entrée de l'application
├── models/
│   ├── budget_model.dart        # Modèle de données pour les budgets
│   └── user_model.dart          # Modèle de données pour les utilisateurs
├── pages/
│   ├── home_page.dart           # Page d'accueil non connecté
│   ├── main_navigation.dart     # Navigation principale
│   ├── my_budgets_page.dart     # Page de gestion des budgets
│   ├── dashboard_page.dart      # Tableau de bord
│   ├── add_budget.dart          # Ajout de dépense
│   ├── edit_budget_page.dart    # Édition de dépense
│   └── notifications_page.dart  # Notifications (à venir)
├── authentification_pages/
│   ├── login_page.dart          # Page de connexion
│   └── register.dart            # Page d'inscription
├── drawers_pages/
│   ├── about_application.dart   # Page "À propos"
│   ├── noter_application.dart   # Page de notation
│   └── dark_light.dart          # Mode sombre/clair (à venir)
└── images/                      # Ressources graphiques
```

## 🛠 Technologies utilisées

### **Flutter & Dart**
- Framework Flutter pour le développement cross-platform
- Langage Dart avec programmation orientée objet
- Widgets Material Design pour l'interface utilisateur
- Gestion d'état avec Provider

### **Gestion d'État**
- **Provider** pour la gestion d'état globale
- **ChangeNotifier** pour les modèles observables
- **Consumer** pour la réactivité

### **Persistance des données**
- **SharedPreferences** pour le stockage local
- Modèles sérialisés en JSON
- Gestion des sessions utilisateur

### **UI/UX**
- **Material Design** avec thème personnalisé
- **Flutter Rating Bar** pour le système de notation
- **fl_chart** pour les graphiques interactifs
- **LinearGradient** pour les arrière-plans

## 🎨 Design System

### **Palette de couleurs**
- Violet principal : `#482f66` (AppBar, Drawer)
- Violet clair : `#9c7bda` (Boutons secondaires)
- Violet foncé : `#332b3f` (Boutons sombres)
- Dégradés d'arrière-plan :
  - Violet sombre : `#2A0A3D`
  - Violet moyen : `#4B1A69`
  - Violet clair : `#6D2FA1`

### **Typographie**
- Police principale : **Fortalesia** (logo)
- Polices Material Design standards
- Hiérarchie claire avec différentes tailles et poids

### **Composants UI**
- **AppBar** : Navigation avec titre centré
- **BottomNavigationBar** : Navigation principale
- **Drawer** : Menu latéral avec profil utilisateur
- **Cards** : Affichage des dépenses avec ombres
- **TextField** : Formulaires avec validation
- **Buttons** : Boutons avec styles personnalisés

## 📊 Catégories de dépenses

L'application supporte 8 catégories de dépenses avec icônes emoji :

| Catégorie | Icône | Description |
|-----------|-------|-------------|
| Alimentation | 🍎 | Nourriture et courses |
| Transport | 🚌 | Transports en commun, essence |
| Shopping | 🛍️ | Achats divers |
| Logement | 🏠 | Loyer, électricité, eau |
| Santé | ⚕️ | Médecin, médicaments |
| Education | 🎓 | Cours, livres, frais scolaires |
| Loisirs | 🎮 | Cinéma, restaurants, sorties |
| Autre | ❓ | Dépenses diverses |

## 🔧 Configuration technique

### **Structure des modèles**

#### **BudgetModel**
```dart
{
  "description": "Courses supermarché",
  "montantTotal": 500.0,
  "montantDepense": 80.0,
  "montantRestant": 420.0,
  "date": "15/01/2024",
  "category": "Alimentation",
  "transactions": 3
}
```

#### **UserModel**
```dart
{
  "id": "unique_id",
  "nom": "Doe",
  "prenom": "John",
  "email": "john@example.com",
  "dateInscription": "2024-01-15T10:30:00.000Z"
}
```

### **Dépendances principales (pubspec.yaml)**
```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.1
  shared_preferences: ^2.2.2
  fl_chart: ^0.66.0
  flutter_rating_bar: ^4.0.1
  google_fonts: ^6.1.0
```

## 🚀 Fonctionnalités techniques avancées

### 1. **Gestion d'État avec Provider**
- **MultiProvider** pour l'injection de dépendances
- **BudgetModel** avec ChangeNotifier pour les dépenses
- **AuthModel** avec Singleton pour l'authentification
- **Consumer** pour les mises à jour en temps réel

### 2. **Persistance des données**
- Sauvegarde des utilisateurs dans SharedPreferences
- Sessions persistantes avec currentUserId
- Sérialisation/ désérialisation JSON
- Gestion des erreurs de chargement

### 3. **Validation des formulaires**
- Validation en temps réel des champs obligatoires
- Vérification des formats (email, montants)
- Messages d'erreur contextuels
- Empêchement de la soumission invalide

### 4. **Navigation avancée**
- Navigation nommée et gérée
- Passage de paramètres entre pages
- Retour avec résultats (async/await)
- Gestion du historique de navigation

### 5. **Performance et optimisation**
- Widgets Stateless quand possible
- SingleChildScrollView pour les longues listes
- ListView.builder pour le rendu paresseux
- Optimisation des rebuilds avec Consumer

## 📱 Pages détaillées

### **HomePage** (Page d'accueil)
- Présentation de l'application
- Boutons d'inscription et connexion
- Exemples de budgets pour démonstration
- Design avec dégradés violets

### **MyBudgetsPage** (Gestion des budgets)
- Liste des dépenses avec filtres
- Recherche par description
- Filtrage par catégorie
- Barres de progression pour le suivi
- Bouton d'ajout flottant

### **DashboardPage** (Tableau de bord)
- Total des dépenses
- Graphique circulaire par catégorie
- Dépenses récentes
- Statistiques détaillées
- Animations de chargement

### **AddBudgetPage** (Ajout de dépense)
- Formulaire avec tous les champs nécessaires
- Sélecteur de date
- Choix de catégorie avec icônes
- Validation avant soumission

### **EditBudgetPage** (Modification)
- Édition des champs existants
- Ajout de montants dépensés
- Vérification des limites de budget
- Option de suppression

## 🔐 Système d'authentification

### **Fonctionnalités**
- Inscription avec validation des champs
- Connexion avec persistance de session
- Déconnexion sécurisée
- Gestion des profils utilisateurs
- Avatars avec initiales

### **Sécurité**
- Stockage local sécurisé
- Validation côté client
- Gestion des sessions
- Protection contre les doublons d'email

## 📊 Graphiques et visualisations

### **Pie Chart** (fl_chart)
- Répartition des dépenses par catégorie
- Couleurs personnalisées par catégorie
- Pourcentages affichés
- Légende interactive

### **LinearProgressIndicator**
- Progression des dépenses par catégorie
- Couleur orange pour la cohérence visuelle
- Affichage des montants restants

## 🎯 Points forts de l'application

### **Expérience utilisateur**
- Interface intuitive et moderne
- Navigation fluide entre les pages
- Feedback visuel immédiat
- Design responsive

### **Fonctionnalités pratiques**
- Gestion complète des dépenses
- Statistiques détaillées
- Export visuel des données
- Rappels visuels du budget restant

### **Maintenabilité**
- Code structuré et commenté
- Séparation des responsabilités
- Modèles de données clairs
- Gestion d'état centralisée

## 🔮 Améliorations futures planifiées

### **Fonctionnalités à venir**
1. **Mode sombre/clair** - Adaptation au thème système
2. **Notifications** - Rappels de dépenses et budgets
3. **Export PDF** - Génération de rapports
4. **Synchronisation cloud** - Sauvegarde en ligne
5. **Objectifs d'épargne** - Suivi des économies
6. **Graphiques avancés** - Évolution mensuelle
7. **Multi-devices** - Synchronisation entre appareils
8. **Budgets récurrents** - Dépenses automatiques

### **Optimisations techniques**
- Migration vers Riverpod pour la gestion d'état
- Intégration Firebase pour l'authentification cloud
- Tests unitaires et d'intégration
- Internationalisation (multi-langues)
- Analytics et tracking d'utilisation

## 📱 Installation et exécution

### **Prérequis**
- Flutter SDK (version 3.0+)
- Dart SDK (version 2.19+)
- Éditeur de code (VS Code ou Android Studio)
- Émulateur Android/iOS ou appareil physique

### **Instructions d'installation**
```bash
# Cloner le projet
git clone [url-du-projet]

# Accéder au dossier
cd lassi_expense

# Installer les dépendances
flutter pub get

# Lancer l'application
flutter run
```

### **Configuration pour release**
```bash
# Build pour Android
flutter build apk --release

# Build pour iOS
flutter build ios --release

# Build pour web
flutter build web --release
```

## 🤝 Contribution

Ce projet est open source et les contributions sont les bienvenues. Pour contribuer :

1. Fork le projet
2. Crée une branche pour ta fonctionnalité
3. Commit tes changements
4. Push vers la branche
5. Ouvre une Pull Request

## 📄 Licence

Ce projet est sous licence MIT. Voir le fichier `LICENSE` pour plus de détails.

## 👥 Auteurs

- **Lassina** - Développeur principal
- **Contributors** - Liste des contributeurs

## 🙏 Remerciements

- **Flutter Team** pour le framework exceptionnel
- **Communauté Provider** pour la gestion d'état
- **Tous les testeurs** pour leurs retours précieux

---

**LassiExpense** - Prenez le contrôle de vos finances, simplement et efficacement. 💰📊✨







