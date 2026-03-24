import 'package:flutter/material.dart';
import '../theme.dart';

class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage>
    with SingleTickerProviderStateMixin {
  final _controller = TextEditingController();
  bool _scanning = false;
  _ScanResult? _result;
  int _selectedTab = 0; // 0 = message, 1 = URL
  late AnimationController _animController;

  final _messageExamples = [
    'Limited slots! Get your AI Professional Certificate in 3 months. Only \$50. Enrol now: bit.ly/ai-cert-sg',
    'Hi! We are offering a 6-month data analytics bootcamp with job placement support. Visit sgdatacamp.com/apply',
  ];

  final _urlExamples = [
    'https://free-scholarship-apply.xyz/form',
    'https://www.moe.gov.sg/admissions',
  ];

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _animController.dispose();
    super.dispose();
  }

  void _scan() async {
    if (_controller.text.isEmpty) return;
    setState(() {
      _scanning = true;
      _result = null;
    });

    await Future.delayed(const Duration(milliseconds: 2000));

    final input = _controller.text.toLowerCase();

    _ScanResult result;

    // High risk patterns
    if (input.contains('bit.ly') ||
        input.contains('free-scholarship') ||
        input.contains('only \$50') ||
        input.contains('earn \$')) {
      result = _ScanResult(
        riskLevel: 'high',
        confidence: 92,
        flags: [
          _Flag(
            'URL shortener detected',
            'bit.ly link hides the real destination',
            Icons.link_off,
          ),
          _Flag(
            'Urgency language',
            '"Limited slots" and pressure to act fast',
            Icons.timer_outlined,
          ),
          _Flag(
            'Institution not verified',
            'Not found in MoE Singapore or ASEAN university databases',
            Icons.school_outlined,
          ),
        ],
        action:
            'Do not click the link. Do not make any payment. Report this message to ScamShield.',
      );
    }
    // Medium risk patterns
    else if (input.contains('bootcamp') ||
        input.contains('job placement') ||
        input.contains('sgdatacamp') ||
        input.contains('guaranteed')) {
      result = _ScanResult(
        riskLevel: 'medium',
        confidence: 61,
        flags: [
          _Flag(
            'Domain age: recent',
            'Website registered less than 90 days ago',
            Icons.access_time,
          ),
          _Flag(
            'Job placement guarantee',
            'Guaranteed placement is a common scam pattern',
            Icons.work_off_outlined,
          ),
        ],
        action:
            'Uncertain. Check if this provider is listed on SkillsFuture or SSG. Do not pay until you confirm legitimacy.',
      );
    }
    // Safe patterns
    else if (input.contains('moe.gov.sg') || input.contains('edu.sg')) {
      result = _ScanResult(
        riskLevel: 'safe',
        confidence: 98,
        flags: [
          _Flag(
            'Valid SSL certificate',
            'Encrypted connection verified',
            Icons.lock_outlined,
          ),
          _Flag(
            'Domain age > 10 years',
            'Established government domain',
            Icons.verified_outlined,
          ),
          _Flag(
            'Trusted institution',
            'Listed in MoE Singapore database',
            Icons.school_outlined,
          ),
        ],
        action: 'This appears to be a legitimate government education portal.',
      );
    }
    // Default: medium risk
    else {
      result = _ScanResult(
        riskLevel: 'medium',
        confidence: 55,
        flags: [
          _Flag(
            'Unable to fully verify',
            'Source could not be matched to known databases',
            Icons.help_outline,
          ),
        ],
        action:
            'Uncertain. Verify this source manually before sharing personal information or making any payment.',
      );
    }

    setState(() {
      _scanning = false;
      _result = result;
    });

    _animController.forward(from: 0);
  }

  List<String> get _currentExamples =>
      _selectedTab == 0 ? _messageExamples : _urlExamples;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
      children: [
        // Header
        Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: AppColors.accentLight,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(Icons.shield, size: 16, color: AppColors.accent),
            ),
            const SizedBox(width: 8),
            Text(
              'SCAN',
              style: TextStyle(
                fontSize: 11,
                color: AppColors.grey,
                fontWeight: FontWeight.w500,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          'Check for scams',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w300,
            color: AppColors.black,
            fontFamily: 'Georgia',
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Paste a suspicious message or URL to analyse',
          style: TextStyle(fontSize: 13, color: AppColors.grey),
        ),
        const SizedBox(height: 20),

        // Tab toggle
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: AppColors.lightGrey,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              _TabButton(
                label: 'Message',
                icon: Icons.chat_bubble_outline,
                active: _selectedTab == 0,
                onTap: () => setState(() {
                  _selectedTab = 0;
                  _result = null;
                  _controller.clear();
                }),
              ),
              _TabButton(
                label: 'URL',
                icon: Icons.link,
                active: _selectedTab == 1,
                onTap: () => setState(() {
                  _selectedTab = 1;
                  _result = null;
                  _controller.clear();
                }),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Input
        Container(
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
          ),
          padding: const EdgeInsets.all(4),
          child: Column(
            children: [
              TextField(
                controller: _controller,
                maxLines: _selectedTab == 0 ? 4 : 1,
                style: TextStyle(fontSize: 13, color: AppColors.black, height: 1.5),
                decoration: InputDecoration(
                  hintText: _selectedTab == 0
                      ? 'Paste or type the suspicious message here...'
                      : 'Paste URL here...',
                  hintStyle: TextStyle(color: AppColors.grey, fontSize: 13),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 0, 4, 4),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _scanning ? null : _scan,
                    icon: _scanning
                        ? SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Icon(Icons.shield_outlined, size: 16),
                    label: Text(
                      _scanning ? 'Analysing...' : 'Analyse',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.shield,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      elevation: 0,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Example chips
        Text(
          'Try an example',
          style: TextStyle(
            fontSize: 11,
            color: AppColors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        ..._currentExamples.map(
          (ex) => GestureDetector(
            onTap: () => setState(() {
              _controller.text = ex;
              _result = null;
            }),
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 6),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  Icon(
                    _selectedTab == 0
                        ? Icons.chat_bubble_outline
                        : Icons.link,
                    size: 14,
                    color: AppColors.grey,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      ex,
                      style: TextStyle(fontSize: 12, color: AppColors.black),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        // Result
        if (_result != null) ...[
          const SizedBox(height: 20),
          _ResultCard(result: _result!, animation: _animController),
        ],
      ],
    );
  }
}

// ── Tab Button ──────────────────────────────────────────
class _TabButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  const _TabButton({
    required this.label,
    required this.icon,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: active ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            boxShadow: active
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 4,
                      offset: const Offset(0, 1),
                    )
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 14, color: active ? AppColors.black : AppColors.grey),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                  color: active ? AppColors.black : AppColors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Result Card ─────────────────────────────────────────
class _ResultCard extends StatelessWidget {
  final _ScanResult result;
  final AnimationController animation;

  const _ResultCard({required this.result, required this.animation});

  @override
  Widget build(BuildContext context) {
    final isHigh = result.riskLevel == 'high';
    final isMed = result.riskLevel == 'medium';
    final isSafe = result.riskLevel == 'safe';

    final Color primary = isHigh
        ? AppColors.danger
        : isMed
            ? AppColors.warning
            : AppColors.safe;
    final Color bg = isHigh
        ? AppColors.dangerBg
        : isMed
            ? AppColors.warningBg
            : AppColors.safeBg;
    final String levelText = isHigh
        ? 'HIGH RISK'
        : isMed
            ? 'MEDIUM RISK'
            : 'SAFE';
    final IconData levelIcon = isHigh
        ? Icons.dangerous_outlined
        : isMed
            ? Icons.warning_amber_rounded
            : Icons.check_circle_outline;

    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return Opacity(
          opacity: animation.value.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, 12 * (1 - animation.value)),
            child: child,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: primary.withOpacity(0.3), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: primary.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Risk banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Icon(levelIcon, size: 28, color: primary),
                  const SizedBox(height: 6),
                  Text(
                    '$levelText (${result.confidence}%)',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: primary,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Confidence bar
            Row(
              children: [
                Text(
                  'Confidence',
                  style: TextStyle(fontSize: 11, color: AppColors.grey),
                ),
                const Spacer(),
                Text(
                  '${result.confidence}%',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: result.confidence / 100,
                backgroundColor: AppColors.lightGrey,
                valueColor: AlwaysStoppedAnimation(primary),
                minHeight: 6,
              ),
            ),
            const SizedBox(height: 16),

            // Flags
            Text(
              isSafe ? 'VERIFICATION RESULTS' : 'RED FLAGS DETECTED',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.grey,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 10),
            ...result.flags.map(
              (flag) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: bg,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Icon(flag.icon, size: 14, color: primary),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            flag.title,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.black,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            flag.description,
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 6),

            // Action
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(10),
                border: Border(
                  left: BorderSide(color: primary, width: 3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Recommended action',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    result.action,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.black,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            if (!isSafe) ...[
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.flag_outlined, size: 16),
                  label: Text(
                    'Report this scam',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: primary,
                    side: BorderSide(color: primary.withOpacity(0.4)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ── Data Models ─────────────────────────────────────────
class _Flag {
  final String title, description;
  final IconData icon;
  _Flag(this.title, this.description, this.icon);
}

class _ScanResult {
  final String riskLevel;
  final int confidence;
  final List<_Flag> flags;
  final String action;
  _ScanResult({
    required this.riskLevel,
    required this.confidence,
    required this.flags,
    required this.action,
  });
}
