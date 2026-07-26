import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/responsive.dart';

const _primary = AppColors.sidebarTop;
const _primaryLight = AppColors.sidebarBottom;
const _textDark = AppColors.textDark;
const _textLight = AppColors.textLight;

const _cardColor = AppColors.cardBackground;

// ─────────────────────────────────────────────────────────────────────────────
// MODEL
// ─────────────────────────────────────────────────────────────────────────────
class _ChatMessage {
  final String content;
  final bool isUser;
  _ChatMessage({required this.content, required this.isUser});
}

// ─────────────────────────────────────────────────────────────────────────────
// SCREEN
// ─────────────────────────────────────────────────────────────────────────────
class UserAnalyseAiScreen extends StatefulWidget {
  const UserAnalyseAiScreen({super.key});

  @override
  State<UserAnalyseAiScreen> createState() => _UserAnalyseAiScreenState();
}

class _UserAnalyseAiScreenState extends State<UserAnalyseAiScreen>
    with TickerProviderStateMixin {
  final TextEditingController _promptController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<_ChatMessage> _messages = [];
  bool _isAnalyzing = false;
  late AnimationController _avatarAnimController;
  late Animation<double> _avatarScaleAnim;

  @override
  void initState() {
    super.initState();
    _avatarAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _avatarScaleAnim = CurvedAnimation(
      parent: _avatarAnimController,
      curve: Curves.elasticOut,
    );
    _avatarAnimController.forward();
  }

  @override
  void dispose() {
    _avatarAnimController.dispose();
    _promptController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _handleSend() {
    final text = _promptController.text.trim();
    if (text.isEmpty || _isAnalyzing) return;

    setState(() {
      _messages.add(_ChatMessage(content: text, isUser: true));
      _promptController.clear();
      _isAnalyzing = true;
    });

    _scrollToBottom();

    Future.delayed(const Duration(milliseconds: 2000), () {
      if (!mounted) return;
      final response = _generateFakeResponse(text);
      setState(() {
        _isAnalyzing = false;
        _messages.add(_ChatMessage(content: response, isUser: false));
      });
      _scrollToBottom();
    });
  }

  String _generateFakeResponse(String query) {
    final lower = query.toLowerCase();
    if (lower.contains('fake') || lower.contains('faux') || lower.contains('vérifier')) {
      return '🔍 Analyse terminée.\n\n'
          'Cette information présente plusieurs signaux d\'alerte :\n'
          '• La source n\'est pas répertoriée dans nos bases de données certifiées.\n'
          '• Le contenu contient des formulations émotionnelles typiques de la désinformation.\n\n'
          '⚠️ Verdict : Information potentiellement FAUSSE. Nous vous recommandons de vérifier via des sources officielles (AFP, Reuters, Le Monde).';
    } else if (lower.contains('phishing') || lower.contains('message') || lower.contains('email')) {
      return '🛡️ Analyse de sécurité complète.\n\n'
          'Ce message présente des caractéristiques de tentative de phishing :\n'
          '• Urgence artificielle détectée ("agissez maintenant")\n'
          '• Lien suspect avec domaine non standard\n'
          '• Demande de données personnelles\n\n'
          '🚨 Verdict : DANGEREUX. Ne cliquez sur aucun lien et supprimez ce message.';
    } else if (lower.contains('lien') || lower.contains('url') || lower.contains('source')) {
      return '🌐 Évaluation de la source.\n\n'
          'Notre analyse de fiabilité révèle :\n'
          '• Domaine enregistré récemment (< 6 mois)\n'
          '• Aucune mention dans les médias de référence\n'
          '• Absence de mentions légales\n\n'
          '⚠️ Verdict : Source peu fiable. Évitez de partager ce lien.';
    } else {
      return '✅ Analyse complète.\n\n'
          'D\'après nos algorithmes de vérification :\n'
          '• Aucune alerte de sécurité majeure détectée.\n'
          '• Le contenu semble cohérent avec les sources de référence.\n\n'
          '✔️ Verdict : Information a priori FIABLE. Toutefois, restez toujours vigilant et croisez les sources.';
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent + 120,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _cardColor,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            switchInCurve: Curves.easeOutQuart,
            switchOutCurve: Curves.easeInQuart,
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.04),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            ),
            child: _messages.isEmpty ? _buildWelcomeView() : _buildChatView(),
          ),
        ),
      ),
    );
  }

  // ── WELCOME VIEW ────────────────────────────────────────────────────────────
  Widget _buildWelcomeView() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = context.isMobile;
        final suggestions = [
          _SuggestionCard(
            icon: Icons.fact_check_outlined,
            title: "Vérifier une info",
            description: "Analysez un fait ou une actualité pour détecter les fakes news.",
            onTap: () => _promptController.text = "Vérifier cette information : ",
          ),
          _SuggestionCard(
            icon: Icons.security_outlined,
            title: "Analyser un message",
            description: "Détectez si un message contient une tentative de phishing.",
            onTap: () => _promptController.text = "Analyser ce message suspect : ",
          ),
          _SuggestionCard(
            icon: Icons.link_rounded,
            title: "Évaluer une source",
            description: "Vérifiez la fiabilité d'un lien web ou d'un nom de domaine.",
            onTap: () => _promptController.text = "Évaluer la fiabilité de ce lien : ",
          ),
        ];

        return SingleChildScrollView(
          key: const ValueKey('welcome'),
          padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 32, vertical: isMobile ? 24 : 40),
          child: Column(
            children: [
              ScaleTransition(
                scale: _avatarScaleAnim,
                child: Container(
                  width: isMobile ? 60 : 72,
                  height: isMobile ? 60 : 72,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const RadialGradient(
                      colors: [Color(0xFFE1BEE7), Color(0xFF06B6D4)],
                      radius: 0.8,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: _primary.withOpacity(0.35),
                        blurRadius: 32,
                        spreadRadius: 8,
                      )
                    ],
                  ),
                  child: Icon(Icons.smart_toy_rounded, color: _cardColor, size: isMobile ? 30 : 36),
                ),
              ),
              SizedBox(height: isMobile ? 16 : 24),
              Text(
                "Salut, Utilisateur Validé",
                style: GoogleFonts.outfit(
                  fontSize: isMobile ? 18 : 22,
                  color: _primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              _buildInputBox(),
              SizedBox(height: isMobile ? 24 : 40),
              if (isMobile)
                Column(
                  children: suggestions
                      .expand((card) => [card, const SizedBox(height: 12)])
                      .toList()
                    ..removeLast(),
                )
              else
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: suggestions[0]),
                    const SizedBox(width: 16),
                    Expanded(child: suggestions[1]),
                    const SizedBox(width: 16),
                    Expanded(child: suggestions[2]),
                  ],
                ),
              SizedBox(height: isMobile ? 24 : 40),
              Text(
                "L'IA de SocialWise peut faire des erreurs. Vérifiez toujours les informations importantes.",
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  color: _textLight.withOpacity(0.55),
                  fontSize: isMobile ? 11 : 12,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ── CHAT VIEW ───────────────────────────────────────────────────────────────
  Widget _buildChatView() {
    return Column(
      key: const ValueKey('chat'),
      children: [
        // Header barre
        Container(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
          decoration: BoxDecoration(
            color: _cardColor,
            border: Border(bottom: BorderSide(color: Colors.grey.withOpacity(0.12))),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _primary.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.smart_toy_rounded, color: _primary, size: 20),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Assistant IA — SocialWise",
                    style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold, color: _textDark),
                  ),
                  Text(
                    "Analyse & Vérification d'informations",
                    style: GoogleFonts.inter(fontSize: 12, color: _textLight),
                  ),
                ],
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: () => setState(() => _messages.clear()),
                icon: const Icon(Icons.refresh_rounded, size: 16),
                label: Text("Nouvelle conversation", style: GoogleFonts.inter(fontSize: 12)),
                style: TextButton.styleFrom(foregroundColor: _textLight),
              ),
            ],
          ),
        ),

        // Messages
        Expanded(
          child: ListView.builder(
            controller: _scrollController,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            itemCount: _messages.length + (_isAnalyzing ? 1 : 0),
            itemBuilder: (context, index) {
              if (index == _messages.length) {
                return _buildTypingBubble();
              }
              final msg = _messages[index];
              return _AnimatedMessageBubble(message: msg, index: index);
            },
          ),
        ),

        // Input box en bas
        Container(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
          decoration: BoxDecoration(
            color: _cardColor,
            border: Border(top: BorderSide(color: Colors.grey.withOpacity(0.1))),
          ),
          child: _buildInputBox(),
        ),
      ],
    );
  }

  // ── TYPING INDICATOR ────────────────────────────────────────────────────────
  Widget _buildTypingBubble() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            margin: const EdgeInsets.only(right: 10),
            width: 32,
            height: 32,
            decoration: const BoxDecoration(color: _primary, shape: BoxShape.circle),
            child: const Icon(Icons.smart_toy_rounded, color: _cardColor, size: 16),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F5FF),
              borderRadius: BorderRadius.circular(20).copyWith(bottomLeft: const Radius.circular(4)),
              border: Border.all(color: _primary.withOpacity(0.1)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _PulsingDot(delay: 0),
                const SizedBox(width: 5),
                _PulsingDot(delay: 180),
                const SizedBox(width: 5),
                _PulsingDot(delay: 360),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── INPUT BOX ───────────────────────────────────────────────────────────────
  Widget _buildInputBox() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F5FF),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _primary.withOpacity(0.15)),
        boxShadow: [
          BoxShadow(
            color: _primary.withOpacity(0.05),
            blurRadius: 20,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        children: [
          TextField(
            controller: _promptController,
            maxLines: 4,
            minLines: 1,
            style: GoogleFonts.inter(fontSize: 15, color: _textDark),
            decoration: InputDecoration(
              hintText: 'Posez votre question ou collez une information à vérifier...',
              hintStyle: GoogleFonts.inter(
                color: _textLight.withOpacity(0.5),
                fontSize: 15,
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
            onSubmitted: (_) => _handleSend(),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              _ChipButton(
                icon: Icons.search_rounded,
                label: "Analyse Profonde",
                onTap: () {},
              ),
              const SizedBox(width: 10),
              _IconBtn(icon: Icons.image_outlined, onTap: () {}),
              _IconBtn(icon: Icons.mic_none_rounded, onTap: () {}),
              const Spacer(),
              _IconBtn(icon: Icons.attach_file_rounded, onTap: () {}),
              const SizedBox(width: 8),
              // Send button
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  color: _isAnalyzing ? Colors.grey.shade300 : _primary,
                  shape: BoxShape.circle,
                  boxShadow: _isAnalyzing
                      ? []
                      : [BoxShadow(color: _primary.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 4))],
                ),
                child: IconButton(
                  icon: _isAnalyzing
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                        )
                      : const Icon(Icons.arrow_upward_rounded),
                  color: _cardColor,
                  iconSize: 20,
                  onPressed: _isAnalyzing ? null : _handleSend,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// ANIMATED MESSAGE BUBBLE
// ─────────────────────────────────────────────────────────────────────────────
class _AnimatedMessageBubble extends StatefulWidget {
  final _ChatMessage message;
  final int index;
  const _AnimatedMessageBubble({required this.message, required this.index});

  @override
  State<_AnimatedMessageBubble> createState() => _AnimatedMessageBubbleState();
}

class _AnimatedMessageBubbleState extends State<_AnimatedMessageBubble>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _opacity;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _opacity = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: Offset(widget.message.isUser ? 0.05 : -0.05, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isUser = widget.message.isUser;
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(
        position: _slide,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
            children: [
              if (!isUser) ...[
                Container(
                  margin: const EdgeInsets.only(right: 10),
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(color: _primary, shape: BoxShape.circle),
                  child: const Icon(Icons.smart_toy_rounded, color: _cardColor, size: 16),
                ),
              ],
              Flexible(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 580),
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                  decoration: BoxDecoration(
                    color: isUser ? _primary : const Color(0xFFF8F5FF),
                    borderRadius: BorderRadius.circular(20).copyWith(
                      bottomRight: isUser ? const Radius.circular(4) : const Radius.circular(20),
                      bottomLeft: !isUser ? const Radius.circular(4) : const Radius.circular(20),
                    ),
                    border: isUser ? null : Border.all(color: _primary.withOpacity(0.1)),
                    boxShadow: [
                      BoxShadow(
                        color: (isUser ? _primary : Colors.grey).withOpacity(0.1),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Text(
                    widget.message.content,
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      color: isUser ? Colors.white : _textDark,
                      height: 1.55,
                    ),
                  ),
                ),
              ),
              if (isUser) const SizedBox(width: 8),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// PULSING DOT (typing indicator)
// ─────────────────────────────────────────────────────────────────────────────
class _PulsingDot extends StatefulWidget {
  final int delay;
  const _PulsingDot({required this.delay});

  @override
  State<_PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<_PulsingDot> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _ctrl.repeat(reverse: true);
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: Tween<double>(begin: 0.2, end: 1.0).animate(_ctrl),
      child: Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          color: _primary.withOpacity(0.7),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// SUGGESTION CARD
// ─────────────────────────────────────────────────────────────────────────────
class _SuggestionCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  const _SuggestionCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  State<_SuggestionCard> createState() => _SuggestionCardState();
}

class _SuggestionCardState extends State<_SuggestionCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: _hovered ? _primary.withOpacity(0.04) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _hovered ? _primary.withOpacity(0.25) : Colors.grey.withOpacity(0.15),
            ),
            boxShadow: _hovered
                ? [BoxShadow(color: _primary.withOpacity(0.08), blurRadius: 16, offset: const Offset(0, 6))]
                : [],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(widget.icon, color: _hovered ? _primary : _textDark, size: 22),
              const SizedBox(height: 12),
              Text(
                widget.title,
                style: GoogleFonts.outfit(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: _hovered ? _primary : _textDark,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.description,
                style: GoogleFonts.inter(fontSize: 13, color: _textLight, height: 1.4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// HELPERS
// ─────────────────────────────────────────────────────────────────────────────
class _ChipButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _ChipButton({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: _cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _primary.withOpacity(0.2)),
        ),
        child: Row(
          children: [
            Icon(icon, color: _primary, size: 15),
            const SizedBox(width: 6),
            Text(label, style: GoogleFonts.inter(color: _primary, fontSize: 13, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}

class _IconBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _IconBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(icon),
      color: _textLight,
      iconSize: 20,
      constraints: const BoxConstraints(),
      padding: const EdgeInsets.all(8),
      onPressed: onTap,
    );
  }
}
