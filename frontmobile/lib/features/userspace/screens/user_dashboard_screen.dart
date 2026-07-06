import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'education/education_screen.dart';

// ─── Design System (synchronisé avec landing_screen & user_main_screen) ────────
const _primary = Color(0xFF9B27AF);
const _primaryLight = Color(0xFFD500F9);
const _textDark = Color(0xFF1E1E24);
const _textLight = Color(0xFF6B7280);
const _bgColor = Color(0xFFF8F5FF);

class UserDashboardScreen extends StatelessWidget {
  const UserDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isDesktop = w >= 900;
    final isTablet = w >= 600 && w < 900;
    final isMobile = w < 600;

    return Scaffold(
      backgroundColor: _bgColor,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isDesktop ? 48 : (isTablet ? 32 : 0),
            vertical: isDesktop ? 40 : (isTablet ? 24 : 0),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!isDesktop) _buildMobileHeader(context),
              if (isDesktop) _buildDesktopHeader(context),
              SizedBox(height: isDesktop ? 32 : 24),
              _buildWelcomeBanner(isDesktop, isMobile),
              SizedBox(height: isDesktop ? 40 : 28),
              _buildSectionTitle(Icons.newspaper_rounded, 'À la une'),
              const SizedBox(height: 16),
              _buildNewsSection(isDesktop, isMobile),
              SizedBox(height: isDesktop ? 40 : 28),
              _buildSectionTitle(Icons.flash_on_rounded, 'Accès rapide'),
              const SizedBox(height: 16),
              _buildQuickAccess(context, isDesktop, isMobile),
              SizedBox(height: isDesktop ? 40 : 28),
              _buildSectionTitle(Icons.insights_rounded, 'Votre progression'),
              const SizedBox(height: 16),
              _buildProgressSection(isDesktop, isMobile),
              SizedBox(height: isDesktop ? 40 : 28),
              _buildSectionTitle(Icons.lightbulb_rounded, 'Conseils du jour'),
              const SizedBox(height: 16),
              _buildTipsSection(isDesktop, isMobile),
              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Header ────────────────────────────────────────────────────────────────

  Widget _buildMobileHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.waving_hand_rounded, size: 18, color: _primary),
                    const SizedBox(width: 6),
                    Text('Bonjour', style: GoogleFonts.inter(fontSize: 14, color: _textLight)),
                  ],
                ),
                Text('Futur Expert', style: GoogleFonts.outfit(fontSize: 26, fontWeight: FontWeight.bold, color: _textDark)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(colors: [_primary, _primaryLight]),
            ),
            child: const CircleAvatar(
              radius: 24,
              backgroundImage: NetworkImage('https://api.dicebear.com/7.x/avataaars/png?seed=SocialWise'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.waving_hand_rounded, size: 18, color: _primary),
                const SizedBox(width: 6),
                Text('Bonjour', style: GoogleFonts.inter(fontSize: 15, color: _textLight)),
              ],
            ),
            Text('Futur Expert', style: GoogleFonts.outfit(fontSize: 32, fontWeight: FontWeight.bold, color: _textDark)),
          ],
        ),
        Row(
          children: [
            _buildTopStatChip(Icons.bolt_rounded, '650 XP', 'Points'),
            const SizedBox(width: 12),
            _buildTopStatChip(Icons.local_fire_department_rounded, '7 jours', 'Série'),
            const SizedBox(width: 12),
            _buildTopStatChip(Icons.emoji_events_rounded, 'Niveau 2', 'Rang'),
            const SizedBox(width: 24),
            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(colors: [_primary, _primaryLight]),
              ),
              child: const CircleAvatar(
                radius: 26,
                backgroundImage: NetworkImage('https://api.dicebear.com/7.x/avataaars/png?seed=SocialWise'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTopStatChip(IconData icon, String value, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.withOpacity(0.12)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Row(
        children: [
          Icon(icon, color: _primary, size: 18),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value, style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.bold, color: _textDark)),
              Text(label, style: GoogleFonts.inter(fontSize: 11, color: _textLight)),
            ],
          ),
        ],
      ),
    );
  }

  // ─── Welcome Banner ─────────────────────────────────────────────────────────

  Widget _buildWelcomeBanner(bool isDesktop, bool isMobile) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 0),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(isMobile ? 24 : 32),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [_primary, _primaryLight],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(color: _primary.withOpacity(0.40), blurRadius: 28, offset: const Offset(0, 10)),
          ],
        ),
        child: isDesktop
            ? Row(
                children: [
                  Expanded(child: _bannerText()),
                  const SizedBox(width: 24),
                  _bannerIllustration(),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _bannerText(),
                  const SizedBox(height: 20),
                  _bannerProgressMini(),
                ],
              ),
      ),
    );
  }

  Widget _bannerText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.track_changes_rounded, size: 14, color: Colors.white),
              const SizedBox(width: 6),
              Text(
                'Continuez votre apprentissage',
                style: GoogleFonts.inter(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'Vous êtes à\n65% de votre objectif !',
          style: GoogleFonts.outfit(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold, height: 1.2),
        ),
        const SizedBox(height: 10),
        Text(
          'Encore 350 XP pour débloquer le niveau 3\net accéder à l\'Espace Validé.',
          style: GoogleFonts.inter(color: Colors.white.withOpacity(0.85), fontSize: 14, height: 1.5),
        ),
        const SizedBox(height: 20),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: 0.65,
            backgroundColor: Colors.white.withOpacity(0.25),
            color: Colors.white,
            minHeight: 8,
          ),
        ),
        const SizedBox(height: 8),
        Text('650 / 1000 XP', style: GoogleFonts.inter(color: Colors.white.withOpacity(0.8), fontSize: 12, fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _bannerProgressMini() {
    return Row(
      children: [
        _bannerStat('650', 'XP gagnés'),
        const SizedBox(width: 24),
        _bannerStat('7', 'Jours actifs'),
        const SizedBox(width: 24),
        _bannerStat('3', 'Modules faits'),
      ],
    );
  }

  Widget _bannerStat(String value, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: GoogleFonts.outfit(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
        Text(label, style: GoogleFonts.inter(color: Colors.white.withOpacity(0.75), fontSize: 12)),
      ],
    );
  }

  Widget _bannerIllustration() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _bannerStat('650', 'XP gagnés'),
        const SizedBox(height: 16),
        _bannerStat('7', 'Jours actifs'),
        const SizedBox(height: 16),
        _bannerStat('3', 'Modules faits'),
      ],
    );
  }

  // ─── News Section ───────────────────────────────────────────────────────────

  Widget _buildNewsSection(bool isDesktop, bool isMobile) {
    final cards = [
      _NewsData(
        title: 'Cyber-fraude : les nouveaux pièges',
        category: 'SÉCURITÉ',
        desc: 'Les arnaques en ligne évoluent. Découvrez comment vous protéger efficacement.',
        accentColor: Colors.orange,
        bgColor: Colors.orange.withOpacity(0.08),
        icon: Icons.warning_amber_rounded,
      ),
      _NewsData(
        title: "L'IA peut-elle mentir ?",
        category: 'ÉDUCATION',
        desc: 'Comprenez les biais des algorithmes et apprenez à identifier les fake news.',
        accentColor: Colors.blue,
        bgColor: Colors.blue.withOpacity(0.08),
        icon: Icons.psychology_rounded,
      ),
      _NewsData(
        title: 'Réseaux Sociaux : Mode Zen',
        category: 'SANTÉ NUMÉRIQUE',
        desc: 'Gérez votre empreinte numérique et retrouvez une relation saine avec les réseaux.',
        accentColor: Colors.teal,
        bgColor: Colors.teal.withOpacity(0.08),
        icon: Icons.self_improvement_rounded,
      ),
      _NewsData(
        title: 'Protéger ses données personnelles',
        category: 'VIE PRIVÉE',
        desc: 'RGPD, cookies, mots de passe… les bases pour ne plus être vulnérable.',
        accentColor: const Color(0xFF9B27AF),
        bgColor: const Color(0xFF9B27AF).withOpacity(0.08),
        icon: Icons.lock_rounded,
      ),
    ];

    if (isDesktop) {
      return GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 4,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.85,
        children: cards.map((c) => _NewsCard(data: c)).toList(),
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 0),
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: cards
            .map((c) => Padding(
                  padding: const EdgeInsets.only(right: 14),
                  child: SizedBox(width: 200, child: _NewsCard(data: c)),
                ))
            .toList(),
      ),
    );
  }

  // ─── Quick Access ───────────────────────────────────────────────────────────

  Widget _buildQuickAccess(BuildContext context, bool isDesktop, bool isMobile) {
    final items = [
      _QuickItem(
        icon: Icons.menu_book_rounded,
        label: 'Modules',
        sublabel: '5 disponibles',
        color: const Color(0xFF9B27AF),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EducationScreen())),
      ),
      _QuickItem(
        icon: Icons.quiz_rounded,
        label: 'Quiz',
        sublabel: '2 en cours',
        color: Colors.blue,
        onTap: () {},
      ),
      _QuickItem(
        icon: Icons.emoji_events_rounded,
        label: 'Badges',
        sublabel: '3 débloqués',
        color: Colors.amber[700]!,
        onTap: () {},
      ),
      _QuickItem(
        icon: Icons.forum_rounded,
        label: 'Communauté',
        sublabel: '128 membres',
        color: Colors.teal,
        onTap: () {},
      ),
    ];

    if (isDesktop || !isMobile) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 0),
        child: GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: isDesktop ? 4 : 2,
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: isDesktop ? 2.2 : 1.6,
          children: items.map((item) => _QuickAccessCard(item: item)).toList(),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        childAspectRatio: 1.6,
        children: items.map((item) => _QuickAccessCard(item: item)).toList(),
      ),
    );
  }

  // ─── Progress Section ───────────────────────────────────────────────────────

  Widget _buildProgressSection(bool isDesktop, bool isMobile) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 0),
      child: isDesktop
          ? Row(
              children: [
                Expanded(flex: 2, child: _buildLevelCard()),
                const SizedBox(width: 16),
                Expanded(child: _buildAchievementCard('3', Icons.emoji_events_rounded, 'Badges obtenus', Colors.amber[700]!)),
                const SizedBox(width: 16),
                Expanded(child: _buildAchievementCard('7', Icons.local_fire_department_rounded, 'Jours de suite', Colors.deepOrange)),
                const SizedBox(width: 16),
                Expanded(child: _buildAchievementCard('85%', Icons.check_circle_rounded, 'Taux de réussite', Colors.green)),
              ],
            )
          : Column(
              children: [
                _buildLevelCard(),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(child: _buildAchievementCard('3', Icons.emoji_events_rounded, 'Badges', Colors.amber[700]!)),
                    const SizedBox(width: 12),
                    Expanded(child: _buildAchievementCard('7', Icons.local_fire_department_rounded, 'Série', Colors.deepOrange)),
                    const SizedBox(width: 12),
                    Expanded(child: _buildAchievementCard('85%', Icons.check_circle_rounded, 'Réussite', Colors.green)),
                  ],
                ),
              ],
            ),
    );
  }

  Widget _buildLevelCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 28, offset: const Offset(0, 12)),
          BoxShadow(color: _primary.withOpacity(0.04), blurRadius: 16, offset: const Offset(0, 6)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Niveau 2', style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.bold, color: _primary)),
                  Text('Apprenti Vigilant', style: GoogleFonts.inter(fontSize: 13, color: _textLight)),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.amber.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.stars_rounded, color: Colors.amber, size: 28),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Progression', style: GoogleFonts.inter(fontSize: 12, color: _textLight)),
              Text('650 / 1000 XP', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: _primary)),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: TweenAnimationBuilder<double>(
              duration: const Duration(milliseconds: 800),
              tween: Tween(begin: 0.0, end: 0.65),
              builder: (context, value, child) {
                return LinearProgressIndicator(
                  value: value,
                  backgroundColor: _primary.withOpacity(0.1),
                  valueColor: const AlwaysStoppedAnimation<Color>(_primary),
                  minHeight: 10,
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.rocket_launch_rounded, size: 14, color: _primary),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  'Encore 350 XP pour atteindre le Niveau 3 !',
                  style: GoogleFonts.inter(fontSize: 12, color: _textLight, fontStyle: FontStyle.italic),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementCard(String value, IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 24, offset: const Offset(0, 10)),
          BoxShadow(color: color.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 12),
          Text(value, style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.bold, color: _textDark)),
          const SizedBox(height: 2),
          Text(label, style: GoogleFonts.inter(fontSize: 12, color: _textLight)),
        ],
      ),
    );
  }

  // ─── Tips Section ───────────────────────────────────────────────────────────

  Widget _buildTipsSection(bool isDesktop, bool isMobile) {
    final tips = [
      _TipData(
        icon: Icons.password_rounded,
        title: 'Mot de passe fort',
        desc: 'Utilisez au moins 12 caractères avec des chiffres, symboles et majuscules.',
        color: _primary.withOpacity(0.06),
      ),
      _TipData(
        icon: Icons.search_rounded,
        title: 'Vérifiez les sources',
        desc: 'Avant de partager une info, vérifiez sa provenance sur 2 sources fiables.',
        color: Colors.blue.withOpacity(0.06),
      ),
      _TipData(
        icon: Icons.security_rounded,
        title: 'Double authentification',
        desc: 'Activez la 2FA sur tous vos comptes pour une protection maximale.',
        color: Colors.teal.withOpacity(0.06),
      ),
    ];

    if (isDesktop) {
      return Row(
        children: tips
            .map((t) => Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: _TipCard(data: t),
                  ),
                ))
            .toList(),
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 0),
      child: Column(
        children: tips.map((t) => Padding(padding: const EdgeInsets.only(bottom: 12), child: _TipCard(data: t))).toList(),
      ),
    );
  }

  // ─── Helpers ────────────────────────────────────────────────────────────────

  Widget _buildSectionTitle(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 0),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: _primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: _primary, size: 22),
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: _textDark),
            ),
          ],
        ),
      ),
    );
  }
}

// ────────────────────────────────────────────────────────────────────────────────
// DATA MODELS
// ────────────────────────────────────────────────────────────────────────────────

class _NewsData {
  final String title, category, desc;
  final Color accentColor, bgColor;
  final IconData icon;
  const _NewsData({required this.title, required this.category, required this.desc, required this.accentColor, required this.bgColor, required this.icon});
}

class _QuickItem {
  final IconData icon;
  final String label, sublabel;
  final Color color;
  final VoidCallback onTap;
  const _QuickItem({required this.icon, required this.label, required this.sublabel, required this.color, required this.onTap});
}

class _TipData {
  final IconData icon;
  final String title, desc;
  final Color color;
  const _TipData({required this.icon, required this.title, required this.desc, required this.color});
}

// ────────────────────────────────────────────────────────────────────────────────
// WIDGETS
// ────────────────────────────────────────────────────────────────────────────────

class _NewsCard extends StatelessWidget {
  final _NewsData data;
  const _NewsCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: data.bgColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: data.accentColor.withOpacity(0.12)),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 20, offset: const Offset(0, 8)),
            BoxShadow(color: data.accentColor.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
          ],
        ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: data.accentColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(data.icon, color: data.accentColor, size: 18),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(data.category, style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.bold, color: data.accentColor)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(data.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.bold, color: _textDark, height: 1.2)),
          const SizedBox(height: 8),
          Text(data.desc, maxLines: 3, overflow: TextOverflow.ellipsis, style: GoogleFonts.inter(fontSize: 12, color: _textLight, height: 1.4)),
          const Spacer(),
          Row(
            children: [
              Text('Lire plus', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: data.accentColor)),
              const SizedBox(width: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                child: Icon(Icons.arrow_forward_rounded, size: 13, color: data.accentColor),
              ),
            ],
          ),
        ],
      ),
      ),
    );
  }
}

class _QuickAccessCard extends StatelessWidget {
  final _QuickItem item;
  const _QuickAccessCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: item.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 24, offset: const Offset(0, 10)),
              BoxShadow(color: item.color.withOpacity(0.03), blurRadius: 12, offset: const Offset(0, 4)),
            ],
          ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: item.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(item.icon, color: item.color, size: 22),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(item.label, style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.bold, color: _textDark)),
                const SizedBox(height: 2),
                Text(item.sublabel, style: GoogleFonts.inter(fontSize: 11, color: _textLight)),
              ],
            ),
          ],
        ),
        ),
      ),
    );
  }
}

class _TipCard extends StatelessWidget {
  final _TipData data;
  const _TipCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: data.color,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.grey.withOpacity(0.1)),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 20, offset: const Offset(0, 8)),
          ],
        ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: _primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(data.icon, color: _primary, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data.title, style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.bold, color: _textDark)),
                const SizedBox(height: 6),
                Text(data.desc, style: GoogleFonts.inter(fontSize: 13, color: _textLight, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
      ),
    );
  }
}
