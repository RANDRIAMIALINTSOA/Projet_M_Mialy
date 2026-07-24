import 'package:flutter/material.dart';
import 'lesson_base_screen.dart';

class Lesson4FakeNewsScreen extends StatelessWidget {
  const Lesson4FakeNewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LessonBaseScreen(
      title: 'Vérifier l\'information',
      subtitle: 'Fake news et désinformation • Leçon 1',
      icon: Icons.newspaper_rounded,
      onComplete: () {},
      content: const [
        LessonParagraph('Les fausses informations ("Fake News") se propagent jusqu\'à 6 fois plus vite que les vraies informations sur les réseaux sociaux. Leur but est de tromper, de manipuler l\'opinion publique, ou de générer des clics pour gagner de l\'argent.'),
        LessonHeading('La méthode des "3 V" pour vérifier'),
        LessonHighlight(
          title: '1. Vérifier la Source',
          text: 'Qui a écrit l\'article ? S\'agit-il d\'un média reconnu ou d\'un blog obscur créé il y a 2 jours ? Méfiez-vous des sites dont l\'URL ressemble à celle d\'un vrai journal mais avec une faute de frappe (ex: lemonde.fr.co).',
          icon: Icons.search_rounded,
          color: Colors.blue,
        ),
        LessonHighlight(
          title: '2. Vérifier la Date',
          text: 'Une technique courante consiste à ressortir une vraie photo ou un vrai article, mais vieux de 5 ans, pour le lier à un événement récent et susciter l\'indignation.',
          icon: Icons.calendar_today_rounded,
          color: Colors.teal,
        ),
        LessonHighlight(
          title: '3. Vérifier les Autres Médias',
          text: 'Si une information est vraiment exceptionnelle ("Des extraterrestres ont atterri à Paris !"), elle devrait être reprise par tous les grands médias. Si un seul site en parle, c\'est suspect.',
          icon: Icons.fact_check_rounded,
          color: Colors.green,
        ),
        LessonHeading('Le test croisé des images'),
        LessonParagraph('N\'hésitez pas à utiliser des outils comme la "Recherche inversée d\'image" de Google ou de TinEye. Cela vous permet de savoir si l\'image a déjà été publiée dans un autre contexte par le passé.'),
      ],
    );
  }
}
