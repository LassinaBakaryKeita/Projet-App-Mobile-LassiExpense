/*import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class User {
  String id;
  String nom;
  String prenom;
  String email;
  String? password; // Stocké uniquement pour l'inscription
  DateTime dateInscription;

  User({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.email,
    this.password,
    required this.dateInscription,
  });

  String get nomComplet => '$prenom $nom';

  String get initials {
    if (prenom.isNotEmpty && nom.isNotEmpty) {
      return '${prenom[0]}${nom[0]}'.toUpperCase();
    } else if (prenom.isNotEmpty) {
      return prenom[0].toUpperCase();
    } else if (nom.isNotEmpty) {
      return nom[0].toUpperCase();
    }
    return 'U';
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom': nom,
      'prenom': prenom,
      'email': email,
      'dateInscription': dateInscription.toIso8601String(),
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      nom: json['nom'],
      prenom: json['prenom'],
      email: json['email'],
      dateInscription: DateTime.parse(json['dateInscription']),
    );
  }
}

class AuthModel {
  static final AuthModel _instance = AuthModel._internal();
  factory AuthModel() => _instance;
  AuthModel._internal();

  User? _currentUser;
  User? get currentUser => _currentUser;

  Future<void> register({
    required String nom,
    required String prenom,
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    
    // Vérifier si l'utilisateur existe déjà
    final usersJson = prefs.getStringList('users') ?? [];
    for (var userJson in usersJson) {
      final user = User.fromJson(jsonDecode(userJson));
      if (user.email == email) {
        throw Exception('Cet email est déjà utilisé');
      }
    }

    // Créer nouvel utilisateur
    final newUser = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      nom: nom,
      prenom: prenom,
      email: email,
      password: password,
      dateInscription: DateTime.now(),
    );

    // Sauvegarder
    usersJson.add(jsonEncode(newUser.toJson()));
    await prefs.setStringList('users', usersJson);
    
    // Connecter automatiquement
    await login(email, password);
  }

  Future<bool> login(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getStringList('users') ?? [];

    for (var userJson in usersJson) {
      final user = User.fromJson(jsonDecode(userJson));
      
      // En production, vous devriez hasher le mot de passe!
      // Pour simplifier, on vérifie juste l'email
      if (user.email == email) {
        _currentUser = user;
        await prefs.setString('currentUserId', user.id);
        return true;
      }
    }
    
    return false;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('currentUserId');
    _currentUser = null;
  }

  Future<void> loadCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final currentUserId = prefs.getString('currentUserId');
    
    if (currentUserId != null) {
      final usersJson = prefs.getStringList('users') ?? [];
      for (var userJson in usersJson) {
        final user = User.fromJson(jsonDecode(userJson));
        if (user.id == currentUserId) {
          _currentUser = user;
          break;
        }
      }
    }
  }

  Future<bool> isLoggedIn() async {
    if (_currentUser == null) {
      await loadCurrentUser();
    }
    return _currentUser != null;
  }

  Future<List<User>> getAllUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getStringList('users') ?? [];
    
    return usersJson.map((json) => User.fromJson(jsonDecode(json))).toList();
  }
}*/



import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class User {
  // Propriétés de l'utilisateur
  String id;
  String nom;
  String prenom;
  String email;
  String? password; // Stocké uniquement pour l'inscription
  DateTime dateInscription;

  // Constructeur
  User({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.email,
    this.password,
    required this.dateInscription,
  });

  // Getter pour le nom complet
  String get nomComplet => '$prenom $nom';

  // Getter pour les initiales
  String get initials {
    if (prenom.isNotEmpty && nom.isNotEmpty) {
      return '${prenom[0]}${nom[0]}'.toUpperCase();
    } else if (prenom.isNotEmpty) {
      return prenom[0].toUpperCase();
    } else if (nom.isNotEmpty) {
      return nom[0].toUpperCase();
    }
    return 'U'; // Initiale par défaut
  }

  // Convertir l'objet User en Map (pour JSON)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom': nom,
      'prenom': prenom,
      'email': email,
      'dateInscription': dateInscription.toIso8601String(),
    };
  }

  // Créer un objet User depuis une Map (depuis JSON)
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      nom: json['nom'],
      prenom: json['prenom'],
      email: json['email'],
      dateInscription: DateTime.parse(json['dateInscription']),
    );
  }
}

class AuthModel {
  // Singleton pattern pour une instance unique
  static final AuthModel _instance = AuthModel._internal();
  factory AuthModel() => _instance;
  AuthModel._internal();

  // Utilisateur actuellement connecté
  User? _currentUser;
  User? get currentUser => _currentUser;

  // Méthode pour l'inscription d'un nouvel utilisateur
  Future<void> register({
    required String nom,
    required String prenom,
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    
    // Vérifier si l'utilisateur existe déjà
    final usersJson = prefs.getStringList('users') ?? [];
    for (var userJson in usersJson) {
      final user = User.fromJson(jsonDecode(userJson));
      if (user.email == email) {
        throw Exception('Cet email est déjà utilisé');
      }
    }

    // Créer un nouvel utilisateur
    final newUser = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      nom: nom,
      prenom: prenom,
      email: email,
      password: password,
      dateInscription: DateTime.now(),
    );

    // Sauvegarder l'utilisateur
    usersJson.add(jsonEncode(newUser.toJson()));
    await prefs.setStringList('users', usersJson);
    
    // Connecter automatiquement l'utilisateur
    await login(email, password);
  }

  // Méthode pour la connexion
  Future<bool> login(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getStringList('users') ?? [];

    // Rechercher l'utilisateur par email
    for (var userJson in usersJson) {
      final user = User.fromJson(jsonDecode(userJson));
      
      // Note: En production, il faudrait vérifier le mot de passe hashé
      // Pour simplifier, on vérifie juste l'email
      if (user.email == email) {
        _currentUser = user;
        await prefs.setString('currentUserId', user.id);
        return true;
      }
    }
    
    return false; // Utilisateur non trouvé
  }

  // Méthode pour la déconnexion
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('currentUserId');
    _currentUser = null;
  }

  // Méthode pour charger l'utilisateur courant depuis le stockage
  Future<void> loadCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final currentUserId = prefs.getString('currentUserId');
    
    if (currentUserId != null) {
      final usersJson = prefs.getStringList('users') ?? [];
      for (var userJson in usersJson) {
        final user = User.fromJson(jsonDecode(userJson));
        if (user.id == currentUserId) {
          _currentUser = user;
          break;
        }
      }
    }
  }

  // Vérifier si un utilisateur est connecté
  Future<bool> isLoggedIn() async {
    if (_currentUser == null) {
      await loadCurrentUser();
    }
    return _currentUser != null;
  }

  // Obtenir la liste de tous les utilisateurs
  Future<List<User>> getAllUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getStringList('users') ?? [];
    
    return usersJson.map((json) => User.fromJson(jsonDecode(json))).toList();
  }
}