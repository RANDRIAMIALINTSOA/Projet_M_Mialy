import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/responsive.dart';

const _primary = AppColors.sidebarTop;
const _textDark = AppColors.textDark;
const _textLight = AppColors.textLight;
const _cardColor = AppColors.cardBackground;

class UserHistoryScreen extends StatelessWidget {
  const UserHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5FF),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: context.pagePadding,
              child: isMobile
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          "Historique des Analyses",
                          style: GoogleFonts.outfit(
                            fontSize: context.titleFontSize,
                            fontWeight: FontWeight.bold,
                            color: _textDark,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _buildFilterButton(isMobile),
                      ],
                    )
                  : Row(
                      children: [
                        Text(
                          "Historique des Analyses",
                          style: GoogleFonts.outfit(
                            fontSize: context.titleFontSize,
                            fontWeight: FontWeight.bold,
                            color: _textDark,
                          ),
                        ),
                        const Spacer(),
                        _buildFilterButton(isMobile),
                      ],
                    ),
            ),
            Padding(
              padding: context.pagePaddingHorizontal,
              child: isMobile
                  ? Column(
                      children: [
                        _StatCard(label: "Total", value: "128", color: _primary),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(child: _StatCard(label: "Conformes", value: "98", color: Colors.green)),
                            const SizedBox(width: 12),
                            Expanded(child: _StatCard(label: "Risques", value: "30", color: Colors.teal)),
                          ],
                        ),
                      ],
                    )
                  : Row(
                      children: [
                        Expanded(child: _StatCard(label: "Total", value: "128", color: _primary)),
                        const SizedBox(width: 16),
                        Expanded(child: _StatCard(label: "Conformes", value: "98", color: Colors.green)),
                        const SizedBox(width: 16),
                        Expanded(child: _StatCard(label: "Risques", value: "30", color: Colors.teal)),
                      ],
                    ),
            ),
            SizedBox(height: isMobile ? 16 : 24),
            Expanded(
              child: ListView.builder(
                padding: context.pagePaddingHorizontal,
                itemCount: 8,
                physics: const BouncingScrollPhysics(),
                itemBuilder: (context, index) {
                  final isCompliant = index % 3 != 0;
                  return _HistoryCard(
                    platform: index % 2 == 0 ? "Facebook" : "Instagram",
                    content: index % 2 == 0
                        ? "Ceci est une superbe journée au parc avec mon nouveau compagnon..."
                        : "Analyse d'une image promotionnelle pour le nouveau produit SocialWise.",
                    date: "12 Juin 2026",
                    status: isCompliant ? "Conforme" : "Risque Détecté",
                    isCompliant: isCompliant,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterButton(bool isMobile) {
    return Align(
      alignment: isMobile ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: isMobile ? 12 : 16, vertical: 8),
        decoration: BoxDecoration(
          color: _cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.withOpacity(0.2)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.filter_list_rounded, color: _primary, size: isMobile ? 18 : 20),
            const SizedBox(width: 8),
            Text("Filtrer", style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: _textDark, fontSize: isMobile ? 13 : 14)),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatCard({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 14 : 16),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(context.cardRadius),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: GoogleFonts.outfit(fontSize: isMobile ? 20 : 24, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 4),
          Text(label, style: GoogleFonts.inter(fontSize: 12, color: _textLight)),
        ],
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  final String platform;
  final String content;
  final String date;
  final String status;
  final bool isCompliant;

  const _HistoryCard({
    required this.platform,
    required this.content,
    required this.date,
    required this.status,
    required this.isCompliant,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final statusColor = isCompliant ? Colors.green : Colors.redAccent;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(isMobile ? 16 : 20),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(context.cardRadius),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    platform == "Facebook" ? Icons.facebook_rounded : Icons.camera_alt_rounded,
                    color: platform == "Facebook" ? Colors.blue[800] : Colors.indigo,
                    size: isMobile ? 18 : 20,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    platform,
                    style: GoogleFonts.inter(
                      fontSize: isMobile ? 12 : 13,
                      fontWeight: FontWeight.w600,
                      color: _textDark,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  status,
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            content,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.inter(
              fontSize: isMobile ? 13 : 14,
              fontWeight: FontWeight.w500,
              color: _textDark,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                date,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: _textLight,
                ),
              ),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(0, 0),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  "Voir détails",
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _primary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
