import 'package:flutter/material.dart';

/// Breakpoints alignés avec le reste de l'application.
abstract final class Breakpoints {
  static const double mobile = 600;
  static const double desktop = 900;
  static const double wide = 1200;
}

extension ResponsiveContext on BuildContext {
  Size get screenSize => MediaQuery.sizeOf(this);
  double get screenWidth => screenSize.width;

  bool get isMobile => screenWidth < Breakpoints.mobile;
  bool get isTablet =>
      screenWidth >= Breakpoints.mobile && screenWidth < Breakpoints.desktop;
  bool get isDesktop => screenWidth >= Breakpoints.desktop;
  bool get isWide => screenWidth >= Breakpoints.wide;

  /// Padding de page : 16 mobile, 24 tablette, 32 desktop.
  EdgeInsets get pagePadding {
    if (isMobile) return const EdgeInsets.all(16);
    if (isTablet) return const EdgeInsets.all(24);
    return const EdgeInsets.all(32);
  }

  EdgeInsets get pagePaddingHorizontal {
    if (isMobile) return const EdgeInsets.symmetric(horizontal: 16);
    if (isTablet) return const EdgeInsets.symmetric(horizontal: 24);
    return const EdgeInsets.symmetric(horizontal: 32);
  }

  EdgeInsets get pagePaddingVertical {
    if (isMobile) return const EdgeInsets.symmetric(vertical: 16);
    if (isTablet) return const EdgeInsets.symmetric(vertical: 24);
    return const EdgeInsets.symmetric(vertical: 32);
  }

  /// Safe area padding that accounts for notches and system bars
  EdgeInsets get safePagePadding {
    final mediaQuery = MediaQuery.of(this);
    final bottom = mediaQuery.viewPadding.bottom;
    final horizontal = isMobile ? 16.0 : (isTablet ? 24.0 : 32.0);
    return EdgeInsets.fromLTRB(horizontal, 16, horizontal, bottom > 0 ? bottom + 16 : 16);
  }

  /// Titre principal de page.
  double get titleFontSize {
    if (isMobile) return 22;
    if (isTablet) return 26;
    return 30;
  }

  /// Sous-titre / description de page.
  double get subtitleFontSize => isMobile ? 13 : 15;

  /// Card padding based on screen size.
  EdgeInsets get cardPadding {
    if (isMobile) return const EdgeInsets.all(16);
    return const EdgeInsets.all(24);
  }

  /// Espacement vertical standard entre les sections.
  double get sectionSpacing => isMobile ? 20.0 : 32.0;

  /// Rayon de bordure standard pour les cartes.
  double get cardRadius => isMobile ? 16.0 : 24.0;

  /// Hauteur minimale pour les éléments tactiles (48dp recommandé par Material Design).
  double get minTouchTarget => 48.0;

  /// Vérifie si un texte risque de déborder sur mobile.
  bool get isSmallMobile => screenWidth < 360;

  /// Nombre de colonnes pour grilles de cartes.
  int gridColumns({int mobile = 1, int tablet = 2, int desktop = 3, int wide = 4}) {
    if (screenWidth >= Breakpoints.wide) return wide;
    if (screenWidth >= Breakpoints.desktop) return desktop;
    if (screenWidth >= Breakpoints.mobile) return tablet;
    return mobile;
  }
}

/// Affiche les enfants en [Row] sur desktop/tablette large, en [Column] sur mobile.
class ResponsiveRowColumn extends StatelessWidget {
  final List<Widget> children;
  final double spacing;
  final CrossAxisAlignment columnCrossAxisAlignment;
  final CrossAxisAlignment rowCrossAxisAlignment;
  final MainAxisAlignment rowMainAxisAlignment;

  const ResponsiveRowColumn({
    super.key,
    required this.children,
    this.spacing = 20,
    this.columnCrossAxisAlignment = CrossAxisAlignment.stretch,
    this.rowCrossAxisAlignment = CrossAxisAlignment.start,
    this.rowMainAxisAlignment = MainAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    final useColumn = context.isMobile;
    if (useColumn) {
      return Column(
        crossAxisAlignment: columnCrossAxisAlignment,
        children: _withSpacing(children, spacing, vertical: true),
      );
    }
    return Row(
      crossAxisAlignment: rowCrossAxisAlignment,
      mainAxisAlignment: rowMainAxisAlignment,
      children: _withSpacing(children, spacing, vertical: false),
    );
  }

  List<Widget> _withSpacing(List<Widget> items, double gap, {required bool vertical}) {
    if (items.isEmpty) return items;
    final result = <Widget>[items.first];
    for (var i = 1; i < items.length; i++) {
      result.add(vertical ? SizedBox(height: gap) : SizedBox(width: gap));
      result.add(items[i]);
    }
    return result;
  }
}

/// En-tête de page : titre + description + actions optionnelles.
class ResponsivePageHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final List<Widget>? actions;

  const ResponsivePageHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final titleWidget = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: context.titleFontSize,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 10),
          Text(
            subtitle!,
            style: TextStyle(
              fontSize: context.subtitleFontSize,
              height: 1.5,
            ),
          ),
        ],
      ],
    );

    if (actions == null || actions!.isEmpty) return titleWidget;

    final actionsGrid = ResponsiveGrid(
      mobileColumns: 2,
      tabletColumns: 2,
      desktopColumns: actions!.length.clamp(2, 4),
      spacing: 12,
      runSpacing: 12,
      children: actions!,
    );

    if (context.isMobile || context.isTablet) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          titleWidget,
          SizedBox(height: context.isMobile ? 16 : 20),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: actions!
                  .map((action) => Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: SizedBox(
                          width: context.isMobile ? 160 : 200,
                          child: action,
                        ),
                      ))
                  .toList(),
            ),
          ),
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 2, child: titleWidget),
        const SizedBox(width: 20),
        Expanded(
          flex: 3,
          child: Row(
            children: actions!
                .map((action) => Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: action,
                      ),
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }
}

/// Permet d'afficher des cartes en slide (défilement horizontal) sur mobile/tablette,
/// et en grille/row sur desktop.
class ResponsiveSlideRow extends StatelessWidget {
  final List<Widget> children;
  final double cardWidthMobile;
  final double cardWidthTablet;
  final double spacing;

  const ResponsiveSlideRow({
    super.key,
    required this.children,
    this.cardWidthMobile = 240,
    this.cardWidthTablet = 280,
    this.spacing = 16,
  });

  @override
  Widget build(BuildContext context) {
    if (!context.isDesktop) {
      final cardWidth = context.isMobile ? cardWidthMobile : cardWidthTablet;
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        clipBehavior: Clip.none,
        child: Row(
          children: children
              .map((child) => Container(
                    width: cardWidth,
                    margin: EdgeInsets.only(right: spacing),
                    child: child,
                  ))
              .toList(),
        ),
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children
          .map((child) => Expanded(child: child))
          .expand((w) => [w, SizedBox(width: spacing)])
          .toList()
        ..removeLast(),
    );
  }
}

/// Grille responsive avec espacement uniforme.
class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final int mobileColumns;
  final int tabletColumns;
  final int desktopColumns;
  final double spacing;
  final double runSpacing;

  const ResponsiveGrid({
    super.key,
    required this.children,
    this.mobileColumns = 1,
    this.tabletColumns = 2,
    this.desktopColumns = 3,
    this.spacing = 16,
    this.runSpacing = 16,
  });

  @override
  Widget build(BuildContext context) {
    final cols = context.gridColumns(
      mobile: mobileColumns,
      tablet: tabletColumns,
      desktop: desktopColumns,
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth =
            (constraints.maxWidth - spacing * (cols - 1)) / cols;
        return Wrap(
          spacing: spacing,
          runSpacing: runSpacing,
          children: children
              .map((child) => SizedBox(width: itemWidth, child: child))
              .toList(),
        );
      },
    );
  }
}

/// Défilement horizontal pour tableaux larges sur mobile.
class ResponsiveHorizontalScroll extends StatelessWidget {
  final Widget child;
  final double minWidth;

  const ResponsiveHorizontalScroll({
    super.key,
    required this.child,
    this.minWidth = 720,
  });

  @override
  Widget build(BuildContext context) {
    if (!context.isMobile) return child;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: ConstrainedBox(
        constraints: BoxConstraints(minWidth: minWidth),
        child: child,
      ),
    );
  }
}

/// Colonnes empilées verticalement sur mobile, côte à côte sur desktop.
class ResponsiveColumns extends StatelessWidget {
  final List<Widget> columns;
  final double spacing;

  const ResponsiveColumns({
    super.key,
    required this.columns,
    this.spacing = 20,
  });

  @override
  Widget build(BuildContext context) {
    if (context.isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: _withSpacing(columns, spacing),
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: columns
          .map((col) => Expanded(child: col))
          .expand((w) => [w, SizedBox(width: spacing)])
          .toList()
        ..removeLast(),
    );
  }

  List<Widget> _withSpacing(List<Widget> items, double gap) {
    if (items.isEmpty) return items;
    final result = <Widget>[items.first];
    for (var i = 1; i < items.length; i++) {
      result.add(SizedBox(height: gap));
      result.add(items[i]);
    }
    return result;
  }
}
