import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive.dart';

const _primary = AppColors.sidebarTop;
const _primaryLight = AppColors.sidebarBottom;
const _textDark = AppColors.textDark;
const _textLight = AppColors.textLight;
const _bgColor = AppColors.scaffoldBackground;

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: context.pagePadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          SizedBox(height: context.sectionSpacing),
          _buildQuickActions(context),
          SizedBox(height: context.sectionSpacing),
          SizedBox(height: context.isMobile ? 24 : 36),
          ResponsiveSlideRow(
            cardWidthMobile: 220,
            cardWidthTablet: 250,
            children: [
              _KPICard(title: 'Utilisateurs Actifs', value: '1,248', subtitle: '+12% ce mois', icon: Icons.people_rounded, color: Colors.blue, progress: 0.78),
              _KPICard(title: 'Analyses IA', value: '8,542', subtitle: '+24% ce mois', icon: Icons.auto_awesome, color: _primary, progress: 0.65),
              _KPICard(title: 'Taux de Validation', value: '34.6%', subtitle: '+5.2% ce mois', icon: Icons.verified_rounded, color: Colors.green, progress: 0.85),
              _KPICard(title: 'Signalements', value: '08', subtitle: '-2% ce mois', icon: Icons.warning_amber_rounded, color: Colors.teal, progress: 0.12),
            ],
          ),
          const SizedBox(height: 24),
          ResponsiveColumns(
            columns: [
              Column(
                children: [
                  _buildAnalyticsCard(context),
                  const SizedBox(height: 20),
                  _buildPerformanceCard(),
                ],
              ),
              Column(
                children: [
                  _buildAlertsCard(),
                  const SizedBox(height: 20),
                  _buildActivityFeedCard(),
                ],
              ),
              Column(
                children: [
                  _buildQuickActionsCard(),
                  const SizedBox(height: 20),
                  _buildSystemHealthCard(),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Vue d\'ensemble de la Plateforme',
            style: GoogleFonts.outfit(
                fontSize: context.titleFontSize,
                fontWeight: FontWeight.bold,
                color: _textDark)),
        const SizedBox(height: 8),
        Text(
            'Surveillance en temps réel des métriques clés.\nDernière mise à jour: Il y a 2 minutes',
            style: GoogleFonts.inter(
                fontSize: context.subtitleFontSize,
                color: _textLight,
                height: 1.6)),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    final actions = [
      _buildActionCard(Icons.refresh_rounded, 'Actualiser', true),
      _buildActionCard(Icons.file_download_rounded, 'Exporter', false),
      _buildActionCard(Icons.schedule_rounded, 'Planifier', false),
    ];

    if (context.isDesktop) {
      return Row(
        children: actions
            .map((action) => Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: action,
                  ),
                ))
            .toList(),
      );
    }

    return ResponsiveSlideRow(
      cardWidthMobile: 160,
      cardWidthTablet: 200,
      spacing: 12,
      children: actions,
    );
  }

  Widget _buildActionCard(IconData icon, String text, bool isPrimary) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: isPrimary ? _primary : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isPrimary ? Colors.white : _primary, size: 20),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                text,
                style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: isPrimary ? Colors.white : _textDark),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _KPICard({required String title, required String value, required String subtitle, required IconData icon, required Color color, required double progress}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: color, size: 24),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                child: Text(subtitle, style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w600, color: color)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(value, style: GoogleFonts.outfit(fontSize: 28, fontWeight: FontWeight.bold, color: _textDark)),
          const SizedBox(height: 4),
          Text(title, style: GoogleFonts.inter(fontSize: 12, color: _textLight)),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalyticsCard(BuildContext context) {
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
          context.isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Analyse des Utilisateurs', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _TimeFilter(label: '7J', isSelected: true),
                        _TimeFilter(label: '30J', isSelected: false),
                        _TimeFilter(label: '90J', isSelected: false),
                      ],
                    ),
                  ],
                )
              : Row(
                  children: [
                    Expanded(
                      child: Text('Analyse des Utilisateurs', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
                    ),
                    const SizedBox(width: 12),
                    Row(
                      children: [
                        _TimeFilter(label: '7J', isSelected: true),
                        const SizedBox(width: 8),
                        _TimeFilter(label: '30J', isSelected: false),
                        const SizedBox(width: 8),
                        _TimeFilter(label: '90J', isSelected: false),
                      ],
                    ),
                  ],
                ),
          const SizedBox(height: 24),
          SizedBox(
            height: 200,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: true, drawVerticalLine: false, horizontalInterval: 50),
                borderData: FlBorderData(show: false),
                minX: 0,
                maxX: 6,
                minY: 0,
                maxY: 300,
                lineBarsData: [
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 50),
                      FlSpot(1, 100),
                      FlSpot(2, 150),
                      FlSpot(3, 200),
                      FlSpot(4, 180),
                      FlSpot(5, 250),
                      FlSpot(6, 280),
                    ],
                    isCurved: true,
                    color: _primary,
                    barWidth: 3,
                    dotData: FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      color: _primary.withOpacity(0.1),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _TimeFilter({required String label, required bool isSelected}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isSelected ? _primary : Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(label, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: isSelected ? Colors.white : _textDark)),
    );
  }

  Widget _buildPerformanceCard() {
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
          Text('Performance des Modules', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
          const SizedBox(height: 20),
          _PerformanceRow(label: 'Cyber-Sécurité', value: '92%', color: Colors.green),
          const SizedBox(height: 12),
          _PerformanceRow(label: 'Fake News', value: '87%', color: Colors.blue),
          const SizedBox(height: 12),
          _PerformanceRow(label: 'Politiques', value: '78%', color: Colors.teal),
          const SizedBox(height: 12),
          _PerformanceRow(label: 'Protection', value: '95%', color: Colors.indigo),
        ],
      ),
    );
  }

  Widget _PerformanceRow({required String label, required String value, required Color color}) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Text(label, style: GoogleFonts.inter(fontSize: 13, color: _textDark)),
        ),
        Expanded(
          flex: 3,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: double.parse(value.replaceAll('%', '')) / 100,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 6,
            ),
          ),
        ),
        const SizedBox(width: 12),
        SizedBox(
          width: 40,
          child: Text(value, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: _textDark)),
        ),
      ],
    );
  }

  Widget _buildAlertsCard() {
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
              Text('Alertes Critiques', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: Colors.red.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                child: Text('3 urgentes', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.red)),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _AlertItem(title: 'Pic de trafic inhabituel', subtitle: 'Serveur principal • Il y a 5 min', severity: 'Critique', color: Colors.red),
          const SizedBox(height: 12),
          _AlertItem(title: 'Tentative d\'intrusion détectée', subtitle: 'IP: 192.168.1.45 • Il y a 15 min', severity: 'Haute', color: Colors.teal),
          const SizedBox(height: 12),
          _AlertItem(title: 'Base de données lente', subtitle: 'Latence > 500ms • Il y a 30 min', severity: 'Moyenne', color: Colors.cyan),
        ],
      ),
    );
  }

  Widget _AlertItem({required String title, required String subtitle, required String severity, required Color color}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(color: color.withOpacity(0.2), shape: BoxShape.circle),
            child: Icon(Icons.error_outline_rounded, color: color, size: 16),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.bold, color: _textDark)),
                Text(subtitle, style: GoogleFonts.inter(fontSize: 11, color: _textLight)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: color.withOpacity(0.2), borderRadius: BorderRadius.circular(6)),
            child: Text(severity, style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w600, color: color)),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityFeedCard() {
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
              Text('Flux d\'Activité', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
              Text('Tout voir', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: _primary)),
            ],
          ),
          const SizedBox(height: 20),
          _ActivityFeedItem(icon: Icons.person_add_rounded, title: '15 nouveaux inscrits', time: 'Il y a 10 min', color: Colors.green),
          const SizedBox(height: 12),
          _ActivityFeedItem(icon: Icons.auto_awesome, title: '234 analyses IA traitées', time: 'Il y a 25 min', color: _primary),
          const SizedBox(height: 12),
          _ActivityFeedItem(icon: Icons.verified_rounded, title: '8 certifications validées', time: 'Il y a 45 min', color: Colors.blue),
          const SizedBox(height: 12),
          _ActivityFeedItem(icon: Icons.block_rounded, title: '2 comptes suspendus', time: 'Il y a 1h', color: Colors.red),
        ],
      ),
    );
  }

  Widget _ActivityFeedItem({required IconData icon, required String title, required String time, required Color color}) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
          child: Icon(icon, color: color, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: _textDark)),
              Text(time, style: GoogleFonts.inter(fontSize: 11, color: _textLight)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActionsCard() {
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
          Text('Actions Rapides', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
          const SizedBox(height: 20),
          _QuickActionItem(icon: Icons.person_add_rounded, label: 'Ajouter Admin', color: Colors.blue),
          const SizedBox(height: 12),
          _QuickActionItem(icon: Icons.broadcast_on_personal_rounded, label: 'Envoyer Notification', color: Colors.indigo),
          const SizedBox(height: 12),
          _QuickActionItem(icon: Icons.backup_rounded, label: 'Sauvegarder DB', color: Colors.green),
          const SizedBox(height: 12),
          _QuickActionItem(icon: Icons.settings_rounded, label: 'Maintenance', color: Colors.teal),
        ],
      ),
    );
  }

  Widget _QuickActionItem({required IconData icon, required String label, required Color color}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: _textDark))),
          Icon(Icons.chevron_right_rounded, color: _textLight.withOpacity(0.4), size: 18),
        ],
      ),
    );
  }

  Widget _buildSystemHealthCard() {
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
          Text('Santé du Système', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
          const SizedBox(height: 20),
          _SystemHealthItem(label: 'API Gateway', status: 'Opérationnel', uptime: '99.9%', color: Colors.green),
          const SizedBox(height: 12),
          _SystemHealthItem(label: 'Base de données', status: 'Opérationnel', uptime: '99.8%', color: Colors.green),
          const SizedBox(height: 12),
          _SystemHealthItem(label: 'Service IA', status: 'Chargement élevé', uptime: '95.2%', color: Colors.teal),
          const SizedBox(height: 12),
          _SystemHealthItem(label: 'CDN', status: 'Opérationnel', uptime: '99.9%', color: Colors.green),
        ],
      ),
    );
  }

  Widget _SystemHealthItem({required String label, required String status, required String uptime, required Color color}) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: _textDark)),
              Text('$status • $uptime', style: GoogleFonts.inter(fontSize: 10, color: _textLight)),
            ],
          ),
        ),
      ],
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _QuickActionTile({required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          Text(label, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: _textDark), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _ProfessionalUserChart extends StatelessWidget {
  const _ProfessionalUserChart();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: PieChart(
              PieChartData(
                sectionsSpace: 5,
                centerSpaceRadius: 50,
                startDegreeOffset: -90,
                sections: [
                  PieChartSectionData(
                    color: _primary,
                    value: 816,
                    title: '65%',
                    radius: 22,
                    titleStyle: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  PieChartSectionData(
                    color: Colors.teal[400]!,
                    value: 432,
                    title: '35%',
                    radius: 22,
                    titleStyle: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 30),
          Expanded(
            flex: 3,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ChartLegend(label: "Apprentissage", value: "816 pts", color: _primary),
                const SizedBox(height: 18),
                _ChartLegend(label: "Validés", value: "432 pts", color: Colors.teal[400]!),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.trending_up_rounded, color: Colors.green, size: 16),
                      const SizedBox(width: 8),
                      Text("+12.5% progression", style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.green)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChartLegend extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _ChartLegend({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 14, height: 14, 
          decoration: BoxDecoration(
            color: color, 
            borderRadius: BorderRadius.circular(4),
            boxShadow: [BoxShadow(color: color.withOpacity(0.3), blurRadius: 4, offset: const Offset(0, 2))],
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: GoogleFonts.inter(fontSize: 11, color: _textLight)),
            Text(value, style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.bold, color: _textDark)),
          ],
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final String trend;

  const _StatCard({required this.title, required this.value, required this.icon, required this.color, required this.trend});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
                child: Icon(icon, color: color, size: 22),
              ),
              Text(trend, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: trend.startsWith('+') ? Colors.green : Colors.red)),
            ],
          ),
          const SizedBox(height: 16),
          Text(value, style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold, color: _textDark)),
          Text(title, style: GoogleFonts.inter(fontSize: 12, color: _textLight)),
        ],
      ),
    );
  }
}

class _AdminActivityItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;

  const _AdminActivityItem({required this.title, required this.subtitle, required this.icon, required this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: iconColor.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: _textDark)),
                Text(subtitle, style: GoogleFonts.inter(fontSize: 12, color: _textLight)),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: _textLight.withOpacity(0.4), size: 18),
        ],
      ),
    );
  }
}
