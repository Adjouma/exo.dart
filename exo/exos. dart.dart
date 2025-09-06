import 'dart:io';

void main() {
  stdout.write("Entrez votre âge : ");
  int age = int.parse(stdin.readLineSync()!);

  if (age >= 18) {
    print("Majeur");
  } else {
    print("Mineur");
  }

  stdout.write("Entrez votre note : ");
  double note = double.parse(stdin.readLineSync()!);

  if (note >= 90) {
    print("A");
  } else if (note >= 80) {
    print("B");
  } else if (note >= 70) {
    print("C");
  } else if (note >= 60) {
    print("D");
  } else {
    print("E");
  }

  stdout.write("Entrez un nombre (1-7) : ");
  int jour = int.parse(stdin.readLineSync()!);

  switch (jour) {
    case 1:
      print("Lundi");
      break;
    case 2:
      print("Mardi");
      break;
    case 3:
      print("Mercredi");
      break;
    case 4:
      print("Jeudi");
      break;
    case 5:
      print("Vendredi");
      break;
  }

  stdout.write("Êtes-vous connecté ? (true/false) : ");
  bool estConnecte = stdin.readLineSync() == "true";

  String statut = estConnecte ? "Connecté" : "Déconnecté";
  print("Statut : $statut");

  stdout.write("Entrez un mot de passe : ");
  String mdp = stdin.readLineSync()!;

  bool longAssez = mdp.length >= 8;
  bool contientChiffre = mdp.contains(RegExp(r' \d'));

  if (longAssez && contientChiffre)
    print("Mot de passe valide");
  else
    print("Mot de passe invalide");

  int somme = 0;

  for (int i = 1; i <= 10; i++) somme += i;

  print("Somme =$somme");

  stdout.write("Entrez un nombre : ");
  int n = int.parse(stdin.readLineSync()!);

  for (int i = 1; i <= 10; i++) {
    print("n xi = $n * i");
  }

  for (int i = 10; i >= 0; i--) {
    print(i);
  }
  print("Décollage !");

  String direBonjour(String nom) {
    return "Bonjour,  nom !";
  }

  int max(int a, int b) {
    return (a > b) ? a : b;
  }

  double calculerSurfaceCercle(double rayon) {
    return 3.14159 * rayon * rayon;
  }

  bool estPalindrome(String mot) {
    String inverse = mot.split("").reversed.join("");
    return mot == inverse;
  }

  void afficherProfil(String nom, [int? age]) {
    if (age != null)
      print("Nom :nom, Âge : age");
    else
      print("Nom :nom");
  }
}
