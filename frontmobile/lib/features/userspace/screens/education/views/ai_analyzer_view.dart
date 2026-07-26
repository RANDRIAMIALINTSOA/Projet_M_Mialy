import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'dart:math';
import '../../../../../core/utils/responsive.dart';
import '../edu_data.dart';
import '../education_content.dart';

// ─── Model ────────────────────────────────────────────────────────────────────
class _Message {
  final String text;
  final bool isUser;
  _Message(this.text, {required this.isUser});
}

// ─── Suggestions ─────────────────────────────────────────────────────────────
const _suggestions = [
  _Suggestion(Icons.fact_check_outlined, 'Vérifier une info', 'Analyser la véracité d\'une actualité ou d\'un fait partagé en ligne.', 'Vérifier cette information : les vaccins contiennent des puces 5G selon un article viral.'),
  _Suggestion(Icons.security_outlined, 'Détecter un phishing', 'Identifier si un message contient une tentative de fraude ou d\'hameçonnage.', 'Analyser ce message suspect : Votre compte sera suspendu, cliquez ici pour valider vos informations bancaires.'),
  _Suggestion(Icons.link_rounded, 'Évaluer une source', 'Vérifier la fiabilité d\'un lien ou d\'un nom de domaine inconnu.', 'Évaluer la fiabilité de cette source : infos-choc-exclusives.net/article/scandale-gouvernement'),
];

class _Suggestion {
  final IconData icon;
  final String title;
  final String desc;
  final String prompt;
  const _Suggestion(this.icon, this.title, this.desc, this.prompt);
}

// ─── Fake AI responses ────────────────────────────────────────────────────────
String _fakeResponse(String query) {
  final l = query.toLowerCase();
  if (l.contains('vaccin') || l.contains('puce') || l.contains('5g') || l.contains('complot')) {
    return '🔍 **Analyse terminée — Désinformation détectée**\n\nCette affirmation présente plusieurs signaux d\'alerte :\n\n• ❌ **Source non vérifiée** — Aucune publication scientifique connue ne confirme cette information.\n• ⚠️ **Formulation émotionnelle** — L\'usage de termes comme "complot" ou "caché" est typique des fake news.\n• 🔁 **Viralité artificielle** — Ce type de contenu est conçu pour être partagé massivement sans vérification.\n\n**Verdict : FAUSSE INFORMATION** — Indice de confiance : 94%\n\nConsultez des sources officielles : OMS, Santé Publique France, AFP Factuel.';
  } else if (l.contains('suspendu') || l.contains('bancaire') || l.contains('cliquez') || l.contains('urgent')) {
    return '🛡️ **Analyse de sécurité — Phishing détecté**\n\nCe message présente des caractéristiques classiques d\'une tentative d\'hameçonnage :\n\n• 🚨 **Urgence artificielle** — Pression psychologique pour vous faire agir vite.\n• 🔗 **Demande de données sensibles** — Aucun service légitime ne demande vos informations bancaires par message.\n• 📧 **Expéditeur suspect** — Adresse ou numéro non officiel.\n\n**Verdict : DANGEREUX** — Indice de confiance : 97%\n\nNe cliquez sur aucun lien. Supprimez ce message et signalez-le à signal-spam.fr.';
  } else if (l.contains('source') || l.contains('lien') || l.contains('.net') || l.contains('site')) {
    return '🌐 **Évaluation de source — Non fiable**\n\nNotre analyse de la source révèle :\n\n• 📅 **Domaine récent** — Enregistré il y a moins de 3 mois, aucun historique crédible.\n• 📰 **Aucune mention** — Absent des annuaires de presse et des médias de référence.\n• ⚠️ **Absence de mentions légales** — Non conforme à la législation française sur la presse en ligne.\n\n**Verdict : SOURCE PEU FIABLE** — Indice de confiance : 91%\n\nÉvitez de partager ce lien. Préférez des sources reconnues comme Le Monde, Reuters ou AFP.';
  } else {
    final verdicts = [
      '✅ **Analyse complète — Contenu sain**\n\nD\'après nos algorithmes :\n\n• ✔️ Aucune alerte de sécurité majeure.\n• ✔️ Le ton est neutre et informatif.\n• ✔️ Le contenu est cohérent avec des sources de référence connues.\n\n**Verdict : FIABLE** — Indice de confiance : ${88 + Random().nextInt(10)}%\n\nToutefois, restez vigilant et croisez toujours vos sources avant de partager.',
      '⚠️ **Analyse partielle — Prudence recommandée**\n\nCertains éléments méritent vérification :\n\n• ⚠️ Le contexte de l\'information n\'est pas clair.\n• ⚠️ Des formulations vagues peuvent prêter à confusion.\n\n**Verdict : INCERTAIN** — Indice de confiance : ${65 + Random().nextInt(15)}%\n\nNous vous recommandons de vérifier cette information sur plusieurs sources indépendantes.',
    ];
    return verdicts[Random().nextInt(verdicts.length)];
  }
}

// ─── View ─────────────────────────────────────────────────────────────────────
class AiAnalyzerView extends StatefulWidget {
  final ModuleData module;
  const AiAnalyzerView({super.key, required this.module});
  @override
  State<AiAnalyzerView> createState() => _AiAnalyzerViewState();
}

class _AiAnalyzerViewState extends State<AiAnalyzerView> with TickerProviderStateMixin {
  final _ctrl = TextEditingController();
  final _scroll = ScrollController();
  final List<_Message> _messages = [];
  bool _typing = false;

  late AnimationController _orbAnim;
  late AnimationController _fadeAnim;
  late Animation<double> _fadeOut;

  bool get _hasChat => _messages.isNotEmpty;

  @override
  void initState() {
    super.initState();
    _orbAnim = AnimationController(vsync: this, duration: const Duration(seconds: 3))..repeat(reverse: true);
    _fadeAnim = AnimationController(vsync: this, duration: const Duration(milliseconds: 400), value: 1.0);
    _fadeOut = CurvedAnimation(parent: _fadeAnim, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _orbAnim.dispose();
    _fadeAnim.dispose();
    _ctrl.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _ctrl.text.trim();
    if (text.isEmpty || _typing) return;

    if (!_hasChat) _fadeAnim.reverse();

    setState(() {
      _messages.add(_Message(text, isUser: true));
      _ctrl.clear();
      _typing = true;
    });
    _scrollToBottom();

    await Future.delayed(const Duration(milliseconds: 2000));
    if (!mounted) return;

    setState(() {
      _typing = false;
      _messages.add(_Message(_fakeResponse(text), isUser: false));
    });
    _scrollToBottom();
  }

  void _useSuggestion(String prompt) {
    _ctrl.text = prompt;
    _send();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(_scroll.position.maxScrollExtent + 200,
            duration: const Duration(milliseconds: 400), curve: Curves.easeOut);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    return Column(children: [
      // Breadcrumb
      Padding(
        padding: EdgeInsets.fromLTRB(isMobile ? 16 : 36, isMobile ? 12 : 28, isMobile ? 16 : 36, 0),
        child: Row(children: [
          InkWell(
            onTap: () => context.go('/userspace/education/module/${widget.module.id}'),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.arrow_back_ios_rounded, size: 14, color: kMuted),
              const SizedBox(width: 4),
              Text(widget.module.title, style: GoogleFonts.inter(fontSize: isMobile ? 12 : 14, color: kMuted)),
            ]),
          ),
          const SizedBox(width: 8),
          Icon(Icons.chevron_right, size: 16, color: Colors.grey[300]),
          const SizedBox(width: 8),
          Text('Analyse IA', style: GoogleFonts.inter(fontSize: isMobile ? 12 : 14, fontWeight: FontWeight.w600, color: kDark)),
        ]),
      ),

      // Body
      Expanded(child: _hasChat ? _buildChat() : _buildWelcome()),

      // Input box
      _buildInputBar(),
    ]);
  }

  // ── WELCOME SCREEN ───────────────────────────────────────────────────────────
  Widget _buildWelcome() {
    final isMobile = context.isMobile;
    return FadeTransition(
      opacity: _fadeOut,
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 60, vertical: isMobile ? 20 : 32),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: isMobile ? double.infinity : 720),
            child: Column(children: [
              // Orb
              AnimatedBuilder(
                animation: _orbAnim,
                builder: (_, __) => Container(
                  width: isMobile ? 60 : 80, height: isMobile ? 60 : 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Color.lerp(const Color(0xFFB39DDB), const Color(0xFF7C4DFF), _orbAnim.value)!,
                        Color.lerp(const Color(0xFF7C4DFF), const Color(0xFF26C6DA), _orbAnim.value)!,
                      ],
                    ),
                    boxShadow: [BoxShadow(
                      color: const Color(0xFF7C4DFF).withOpacity(0.3 + 0.15 * _orbAnim.value),
                      blurRadius: isMobile ? 20 : 24 + 16 * _orbAnim.value,
                      spreadRadius: 4,
                    )],
                  ),
                  child: Icon(Icons.auto_awesome_rounded, color: Colors.white, size: isMobile ? 28 : 36),
                ),
              ),
              const SizedBox(height: 20),
              Text('Bonjour, Expert en devenir',
                  style: GoogleFonts.outfit(fontSize: isMobile ? 16 : 18, color: const Color(0xFF7C4DFF), fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Text('Comment puis-je vous aider aujourd\'hui ?',
                  style: GoogleFonts.outfit(fontSize: isMobile ? 22 : 28, fontWeight: FontWeight.bold, color: kDark),
                  textAlign: TextAlign.center),
              const SizedBox(height: 32),
              // Suggestions
              LayoutBuilder(builder: (_, c) {
                if (c.maxWidth > 600) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: _suggestions.map((s) => Expanded(child: Padding(
                      padding: EdgeInsets.only(right: s == _suggestions.last ? 0 : 12),
                      child: _SuggestionCard(s: s, onTap: () => _useSuggestion(s.prompt)),
                    ))).toList(),
                  );
                }
                return Column(children: _suggestions.map((s) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _SuggestionCard(s: s, onTap: () => _useSuggestion(s.prompt)),
                )).toList());
              }),
              const SizedBox(height: 24),
              Text('L\'IA peut faire des erreurs. Vérifiez toujours les informations importantes.',
                  style: GoogleFonts.inter(fontSize: 11, color: Colors.grey[400]), textAlign: TextAlign.center),
            ]),
          ),
        ),
      ),
    );
  }

  // ── CHAT VIEW ────────────────────────────────────────────────────────────────
  Widget _buildChat() {
    final isMobile = context.isMobile;
    return ListView.builder(
      controller: _scroll,
      padding: EdgeInsets.fromLTRB(isMobile ? 16 : 36, 20, isMobile ? 16 : 36, 8),
      itemCount: _messages.length + (_typing ? 1 : 0),
      itemBuilder: (_, i) {
        if (i == _messages.length) return _buildTyping();
        final m = _messages[i];
        return _MessageBubble(message: m);
      },
    );
  }

  Widget _buildTyping() => Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
      Container(
        width: 32, height: 32, margin: const EdgeInsets.only(right: 10),
        decoration: const BoxDecoration(color: Color(0xFF7C4DFF), shape: BoxShape.circle),
        child: const Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 16),
      ),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F0FF),
          borderRadius: BorderRadius.circular(20).copyWith(bottomLeft: const Radius.circular(4)),
          border: Border.all(color: const Color(0xFF7C4DFF).withOpacity(0.1)),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          _PulsingDot(delay: 0), const SizedBox(width: 5),
          _PulsingDot(delay: 150), const SizedBox(width: 5),
          _PulsingDot(delay: 300),
        ]),
      ),
    ]),
  );

  // ── INPUT BAR ────────────────────────────────────────────────────────────────
  Widget _buildInputBar() {
    final isMobile = context.isMobile;
    return Container(
      padding: EdgeInsets.fromLTRB(isMobile ? 16 : 36, 12, isMobile ? 16 : 36, isMobile ? 12 : 28),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.withOpacity(0.1))),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: isMobile ? double.infinity : 760),
          child: Container(
            padding: EdgeInsets.all(isMobile ? 12 : 16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F5FF),
              borderRadius: BorderRadius.circular(isMobile ? 16 : 20),
              border: Border.all(color: const Color(0xFF7C4DFF).withOpacity(0.18)),
              boxShadow: [BoxShadow(color: const Color(0xFF7C4DFF).withOpacity(0.06), blurRadius: 16)],
            ),
            child: Column(children: [
              TextField(
                controller: _ctrl,
                maxLines: isMobile ? 2 : 3, minLines: 1,
                style: GoogleFonts.inter(fontSize: isMobile ? 14 : 15, color: kDark),
                decoration: InputDecoration(
                  hintText: 'Posez votre question ou collez un contenu à analyser...',
                  hintStyle: GoogleFonts.inter(color: Colors.grey[400], fontSize: isMobile ? 13 : 14),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
                onSubmitted: (_) => _send(),
              ),
              const SizedBox(height: 8),
              Row(children: [
                _QuickChip(Icons.fact_check_outlined, 'Vérif. info', () => _useSuggestion(_suggestions[0].prompt)),
                const SizedBox(width: 6),
                _QuickChip(Icons.security_outlined, 'Phishing', () => _useSuggestion(_suggestions[1].prompt)),
                const Spacer(),
                // Send button
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    color: _typing ? Colors.grey.shade300 : const Color(0xFF7C4DFF),
                    shape: BoxShape.circle,
                    boxShadow: _typing ? [] : [BoxShadow(color: const Color(0xFF7C4DFF).withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 4))],
                  ),
                  child: IconButton(
                    icon: _typing
                        ? SizedBox(width: isMobile ? 16 : 18, height: isMobile ? 16 : 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                        : Icon(Icons.arrow_upward_rounded, size: isMobile ? 18 : 20),
                    color: Colors.white,
                    constraints: const BoxConstraints(),
                    padding: EdgeInsets.all(isMobile ? 10 : 12),
                    onPressed: _typing ? null : _send,
                  ),
                ),
              ]),
            ]),
          ),
        ),
      ),
    );
  }
}

// ─── Message Bubble ───────────────────────────────────────────────────────────
class _MessageBubble extends StatefulWidget {
  final _Message message;
  const _MessageBubble({required this.message});
  @override
  State<_MessageBubble> createState() => _MessageBubbleState();
}

class _MessageBubbleState extends State<_MessageBubble> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _opacity;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 350));
    _opacity = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: Offset(widget.message.isUser ? 0.05 : -0.05, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    _ctrl.forward();
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final isUser = widget.message.isUser;
    const aiColor = Color(0xFF7C4DFF);
    final isMobile = context.isMobile;

    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(
        position: _slide,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
            children: [
              if (!isUser) Container(
                width: isMobile ? 28 : 32, height: isMobile ? 28 : 32, margin: EdgeInsets.only(right: isMobile ? 8 : 10),
                decoration: const BoxDecoration(color: aiColor, shape: BoxShape.circle),
                child: Icon(Icons.auto_awesome_rounded, color: Colors.white, size: isMobile ? 14 : 16),
              ),
              Flexible(
                child: Container(
                  constraints: BoxConstraints(maxWidth: isMobile ? double.infinity : 580),
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 14 : 18, vertical: isMobile ? 12 : 14),
                  decoration: BoxDecoration(
                    color: isUser ? aiColor : const Color(0xFFF5F0FF),
                    borderRadius: BorderRadius.circular(isMobile ? 16 : 20).copyWith(
                      bottomRight: isUser ? const Radius.circular(4) : const Radius.circular(20),
                      bottomLeft: !isUser ? const Radius.circular(4) : const Radius.circular(20),
                    ),
                    border: isUser ? null : Border.all(color: aiColor.withOpacity(0.12)),
                    boxShadow: [BoxShadow(
                      color: (isUser ? aiColor : Colors.grey).withOpacity(0.1),
                      blurRadius: 12, offset: const Offset(0, 4),
                    )],
                  ),
                  child: Text(
                    widget.message.text,
                    style: GoogleFonts.inter(
                      fontSize: isMobile ? 13 : 14,
                      color: isUser ? Colors.white : kDark,
                      height: 1.6,
                    ),
                  ),
                ),
              ),
              if (isUser) const SizedBox(width: 6),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Suggestion Card ──────────────────────────────────────────────────────────
class _SuggestionCard extends StatefulWidget {
  final _Suggestion s;
  final VoidCallback onTap;
  const _SuggestionCard({required this.s, required this.onTap});
  @override
  State<_SuggestionCard> createState() => _SuggestionCardState();
}

class _SuggestionCardState extends State<_SuggestionCard> {
  bool _hovered = false;
  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.all(isMobile ? 14 : 18),
          decoration: BoxDecoration(
            color: _hovered ? const Color(0xFF7C4DFF).withOpacity(0.04) : Colors.white,
            borderRadius: BorderRadius.circular(isMobile ? 12 : 16),
            border: Border.all(color: _hovered ? const Color(0xFF7C4DFF).withOpacity(0.3) : Colors.grey.withOpacity(0.15)),
            boxShadow: _hovered ? [BoxShadow(color: const Color(0xFF7C4DFF).withOpacity(0.08), blurRadius: 16, offset: const Offset(0, 6))] : [],
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(widget.s.icon, size: isMobile ? 18 : 20, color: _hovered ? const Color(0xFF7C4DFF) : kDark),
            const SizedBox(height: 8),
            Text(widget.s.title, style: GoogleFonts.outfit(fontSize: isMobile ? 13 : 14, fontWeight: FontWeight.w700,
                color: _hovered ? const Color(0xFF7C4DFF) : kDark)),
            const SizedBox(height: 6),
            Text(widget.s.desc, style: GoogleFonts.inter(fontSize: isMobile ? 11 : 12, color: kMuted, height: 1.45)),
          ]),
        ),
      ),
    );
  }
}

// ─── Quick Chip ───────────────────────────────────────────────────────────────
class _QuickChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _QuickChip(this.icon, this.label, this.onTap);
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(10),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF7C4DFF).withOpacity(0.25)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 14, color: const Color(0xFF7C4DFF)),
        const SizedBox(width: 5),
        Text(label, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF7C4DFF))),
      ]),
    ),
  );
}

// ─── Pulsing Dot ─────────────────────────────────────────────────────────────
class _PulsingDot extends StatefulWidget {
  final int delay;
  const _PulsingDot({required this.delay});
  @override
  State<_PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<_PulsingDot> with SingleTickerProviderStateMixin {
  late AnimationController _c;
  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    Future.delayed(Duration(milliseconds: widget.delay), () { if (mounted) _c.repeat(reverse: true); });
  }
  @override
  void dispose() { _c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: Tween<double>(begin: 0.2, end: 1.0).animate(_c),
    child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: Color(0xFF7C4DFF), shape: BoxShape.circle)),
  );
}
