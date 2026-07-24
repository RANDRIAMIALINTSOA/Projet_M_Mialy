import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';

const _primary = AppColors.sidebarTop;
const _primaryLight = AppColors.sidebarBottom;
const _textDark = AppColors.textDark;
const _textLight = AppColors.textLight;
const _bgColor = AppColors.scaffoldBackground;

class UserDashboardScreen extends StatelessWidget {
  const UserDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header section
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Salut, Futur Expert',
                      style: GoogleFonts.outfit(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: _textDark,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Bienvenue dans votre espace d\'apprentissage.\nContinuez vos modules pour atteindre l\'Espace Validé.',
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        color: _textLight,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              // Header cards (like the screenshot right side top)
              Expanded(
                flex: 3,
                child: Row(
                  children: [
                    Expanded(child: _buildHeaderCard(Icons.add_rounded, 'Nouvelle note', true)),
                    const SizedBox(width: 16),
                    Expanded(child: _buildHeaderCard(Icons.psychology_rounded, 'Module actuel:\nCyber-fraude', false)),
                    const SizedBox(width: 16),
                    Expanded(child: _buildHeaderCard(Icons.menu_book_rounded, 'Dernière leçon:\nFake News', false)),
                    const SizedBox(width: 16),
                    Expanded(child: _buildHeaderCard(Icons.balance_rounded, 'Règles et\nPolitiques', false)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
          
          // Main content grid
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Column (Notifications & Tasks)
              Expanded(
                flex: 4,
                child: Column(
                  children: [
                    _buildNotificationCard(),
                    const SizedBox(height: 20),
                    _buildTasksCard(),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              
              // Middle Column (Assignments & Premium)
              Expanded(
                flex: 4,
                child: Column(
                  children: [
                    _buildAssignmentCard(),
                    const SizedBox(height: 20),
                    _buildPremiumCard(),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              
              // Right Column (Calendar)
              Expanded(
                flex: 3,
                child: _buildCalendarCard(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderCard(IconData icon, String text, bool isAction) {
    return Container(
      height: 120,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isAction ? Colors.grey[200] : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
      ),
      child: Center(
        child: isAction
            ? Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(color: _primary, shape: BoxShape.circle),
                child: Icon(icon, color: Colors.white, size: 20),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, color: _primary, size: 32),
                  const SizedBox(height: 12),
                  Text(text, textAlign: TextAlign.center, style: GoogleFonts.inter(fontSize: 12, color: _textDark, fontWeight: FontWeight.w600)),
                ],
              ),
      ),
    );
  }

  Widget _buildNotificationCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Notifications', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
              Text('Clear', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: _textLight)),
            ],
          ),
          const SizedBox(height: 20),
          _buildNotifItem('Nouveau Badge', 'Vous avez obtenu "Apprenti Vigilant"', 'Aujourd\'hui', '10:10 AM', true),
          const SizedBox(height: 16),
          _buildNotifItem('Rappel Module', 'N\'oubliez pas de finir la leçon 3', 'Hier', '08:30 PM', false),
        ],
      ),
    );
  }

  Widget _buildNotifItem(String title, String desc, String date, String time, bool isNew) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isNew ? _bgColor : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.bold, color: _textDark)),
                const SizedBox(height: 4),
                Text(desc, style: GoogleFonts.inter(fontSize: 13, color: _textLight)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.calendar_today_rounded, size: 12, color: _textLight),
                    const SizedBox(width: 4),
                    Text(date, style: GoogleFonts.inter(fontSize: 11, color: _textLight)),
                    const SizedBox(width: 12),
                    Icon(Icons.access_time_rounded, size: 12, color: _textLight),
                    const SizedBox(width: 4),
                    Text(time, style: GoogleFonts.inter(fontSize: 11, color: _textLight)),
                  ],
                ),
              ],
            ),
          ),
          Icon(Icons.more_vert_rounded, color: _textLight, size: 20),
        ],
      ),
    );
  }

  Widget _buildAssignmentCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Assignement', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
              Row(
                children: [
                  Icon(Icons.edit_rounded, size: 16, color: _textLight),
                  const SizedBox(width: 4),
                  Text('Edit', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: _textLight)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text('Sécurité', style: GoogleFonts.inter(fontSize: 13, color: _primary, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Text('Compléter le module sur les politiques de confidentialité', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(color: Colors.teal.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
            child: Text('En cours', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.teal)),
          ),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(16)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.add_rounded, color: Colors.blue, size: 18),
                const SizedBox(width: 8),
                Text('Add new assignement', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.blue)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Octobre 2026', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
              Row(
                children: [
                  Icon(Icons.chevron_left_rounded, color: _textLight),
                  Icon(Icons.chevron_right_rounded, color: _textLight),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Days header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim']
                .map((d) => Text(d, style: GoogleFonts.inter(fontSize: 12, color: _textLight)))
                .toList(),
          ),
          const SizedBox(height: 10),
          // Dates
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('9', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: _textDark)),
              Text('10', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: _textDark)),
              Text('11', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: _textDark)),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(color: Colors.blue, shape: BoxShape.circle),
                child: Text('12', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
              Text('13', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: _textDark)),
              Text('14', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: _textDark)),
              Text('15', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: _textDark)),
            ],
          ),
          const SizedBox(height: 30),
          _buildEventItem('04:30 - 05:30 PM', 'Session Révision', Icons.video_camera_front_rounded, Colors.blue),
          const SizedBox(height: 20),
          _buildEventItem('11:30 - 12:30 PM', 'Quiz Final', Icons.quiz_rounded, Colors.teal),
        ],
      ),
    );
  }

  Widget _buildEventItem(String time, String title, IconData icon, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(time, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: _textDark)),
        const SizedBox(height: 10),
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
              child: Icon(icon, color: color, size: 16),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: _textDark)),
                  Text(time, style: GoogleFonts.inter(fontSize: 12, color: _textLight)),
                ],
              ),
            ),
            Icon(Icons.more_vert_rounded, color: _textLight, size: 20),
          ],
        ),
      ],
    );
  }

  Widget _buildTasksCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Today tasks', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
              Row(
                children: [
                  Icon(Icons.edit_rounded, size: 16, color: _textLight),
                  const SizedBox(width: 12),
                  Icon(Icons.share_rounded, size: 16, color: _textLight),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildTaskItem('Module: Phishing', '10:10', 0.9),
          const Divider(height: 30),
          _buildTaskItem('Module: Mots de passe', '11:20', 0.6),
          const Divider(height: 30),
          _buildTaskItem('Test d\'évaluation', '14:00', 0.0),
        ],
      ),
    );
  }

  Widget _buildTaskItem(String title, String time, double progress) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: _textDark)),
              const SizedBox(height: 4),
              Text('Auj, $time', style: GoogleFonts.inter(fontSize: 12, color: _textLight)),
            ],
          ),
        ),
        Text('${(progress * 100).toInt()}%', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: _textDark)),
        const SizedBox(width: 10),
        Expanded(
          flex: 3,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey[200],
              color: Colors.blue,
              minHeight: 4,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Text(progress > 0.8 ? 'Presque' : (progress == 0 ? 'À faire' : 'En cours'), style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.blue)),
      ],
    );
  }

  Widget _buildPremiumCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF1E1E24), Color(0xFF2563EB)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          const Icon(Icons.verified_rounded, color: Colors.white, size: 40),
          const SizedBox(height: 16),
          Text('Espace Validé', style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 8),
          Text('Débloquez toutes les fonctionnalités', style: GoogleFonts.inter(fontSize: 14, color: Colors.white70)),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
            child: Text('Obtenir', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
