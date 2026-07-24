import 'package:flutter/material.dart';
import 'lesson_base_screen.dart';

class Lesson3PasswordsScreen extends StatelessWidget {
  const Lesson3PasswordsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LessonBaseScreen(
      title: 'Sécurité et Mots de passe',
      subtitle: 'Les bases de la cyber-fraude • Leçon 3',
      icon: Icons.password_rounded,
      onComplete: () {},
      content: const [
        LessonParagraph('Votre mot de passe est souvent la seule ligne de défense entre un pirate et vos données personnelles. Pourtant, "123456" ou "azerty" restent parmi les mots de passe les plus utilisés au monde. Si votre mot de passe est faible, toutes vos protections sont inutiles.'),
        LessonHeading('Qu\'est-ce qu\'un mot de passe fort ?'),
        LessonParagraph('Un mot de passe robuste doit comporter au moins 12 caractères et mélanger des lettres (majuscules et minuscules), des chiffres et des caractères spéciaux (!, ?, @, #). Mieux encore : utilisez une phrase secrète (ex: "LeChatBleuMangeDesPommes!42"). Elle est facile à retenir pour vous, mais quasi-impossible à deviner pour une machine.'),
        LessonHighlight(
          title: 'Erreurs à éviter absolument',
          text: '- Utiliser le même mot de passe pour plusieurs sites. Si l\'un est piraté, tous vos comptes sont compromis.\n- Utiliser des informations personnelles (date de naissance, nom du chien).\n- L\'écrire sur un post-it collé à l\'écran.',
          icon: Icons.error_outline_rounded,
          color: Colors.red,
        ),
        LessonHeading('La Double Authentification (2FA)'),
        LessonParagraph('Même avec un mot de passe parfait, le risque zéro n\'existe pas. La 2FA ajoute une deuxième couche de sécurité : après avoir entré votre mot de passe, vous devez prouver votre identité avec un code envoyé sur votre téléphone ou via une application (comme Google Authenticator).'),
        LessonHighlight(
          title: 'SocialWise et la 2FA',
          text: 'Sur SocialWise, nous exigeons la création de mots de passe robustes dès l\'inscription. De plus, pour accéder à des données sensibles dans l\'Espace Validé, un PIN supplémentaire ou une validation 2FA est requis pour garantir qu\'il s\'agit bien de vous.',
          icon: Icons.shield_rounded,
          color: Color(0xFF2563EB),
        ),
      ],
    );
  }
}
