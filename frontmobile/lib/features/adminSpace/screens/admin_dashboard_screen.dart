import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/theme/app_colors.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Vue d'ensemble",
                style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textDark),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: AppColors.accentPurple.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                child: Text("Juin 2026", style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.accentPurple)),
              ),
            ],
          ),
          const SizedBox(height: 25),
          
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 1.1,
            children: const [
              _StatCard(title: "Utilisateurs", value: "1,248", icon: Icons.people_rounded, color: Colors.blue, trend: "+12%"),
              _StatCard(title: "Analyses IA", value: "8,542", icon: Icons.auto_awesome, color: Colors.purple, trend: "+24%"),
              _StatCard(title: "Certifiés", value: "432", icon: Icons.verified_rounded, color: Colors.green, trend: "+5%"),
              _StatCard(title: "Signalements", value: "08", icon: Icons.warning_amber_rounded, color: Colors.orange, trend: "-2%"),
            ],
          ),
          
          const SizedBox(height: 35),

          Text(
            "Répartition Utilisateurs",
            style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textDark),
          ),
          const SizedBox(height: 20),
          
          const _ProfessionalUserChart(),

          const SizedBox(height: 40),
          
          Text(
            "Activité Plateforme",
            style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textDark),
          ),
          const SizedBox(height: 20),
          
          _AdminActivityItem(
            title: "Nouvel utilisateur inscrit",
            subtitle: "marc.dupont@email.com • Il y a 5 min",
            icon: Icons.person_add_rounded,
            iconColor: Colors.blue,
          ),
          _AdminActivityItem(
            title: "Suspension de contenu",
            subtitle: "Contenu haineux détecté • ID: #9842",
            icon: Icons.block_rounded,
            iconColor: Colors.redAccent,
          ),
          _AdminActivityItem(
            title: "Module mis à jour",
            subtitle: "Cyber-sécurité v2.4 • Par Admin",
            icon: Icons.update_rounded,
            iconColor: Colors.purple,
          ),
          _AdminActivityItem(
            title: "Alerte système",
            subtitle: "Pic d'utilisation des serveurs IA",
            icon: Icons.dns_rounded,
            iconColor: Colors.orange,
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}

class _ProfessionalUserChart extends StatelessWidget {
  const _ProfessionalUserChart();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 240,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.grey.withOpacity(0.08)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 15, offset: const Offset(0, 8))],
      ),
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
                    color: AppColors.accentPurple,
                    value: 816,
                    title: '65%',
                    radius: 22,
                    titleStyle: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  PieChartSectionData(
                    color: Colors.teal[400]!,
                    value: 432,
                    title: '35%',
                    radius: 22,
                    titleStyle: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white),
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
                _ChartLegend(label: "Apprentissage", value: "816 pts", color: AppColors.accentPurple),
                const SizedBox(height: 18),
                _ChartLegend(label: "Validés", value: "432 pts", color: Colors.teal[400]!),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.trending_up_rounded, color: Colors.green, size: 16),
                      const SizedBox(width: 8),
                      Text("+12.5% progression", style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.green)),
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
            Text(label, style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textLight)),
            Text(value, style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textDark)),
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
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.grey.withOpacity(0.08)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
                child: Icon(icon, color: color, size: 20),
              ),
              Text(trend, style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.bold, color: trend.startsWith('+') ? Colors.green : Colors.red)),
            ],
          ),
          const SizedBox(height: 15),
          Text(value, style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textDark)),
          Text(title, style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textLight)),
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
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: iconColor.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark)),
                Text(subtitle, style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textLight)),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: AppColors.textLight.withOpacity(0.3), size: 16),
        ],
      ),
    );
  }
}
