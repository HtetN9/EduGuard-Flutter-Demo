import 'package:flutter/material.dart';
import '../theme.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  bool _shieldOn = true;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
      children: [
        // Top bar
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: AppColors.shieldLight,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(Icons.shield, size: 16, color: AppColors.shield),
                ),
                const SizedBox(width: 8),
                Text(
                  'EduGuard',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.black,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: _shieldOn ? AppColors.shieldLight : AppColors.lightGrey,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _shieldOn ? AppColors.shield : AppColors.grey,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _shieldOn ? 'Protected' : 'Paused',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: _shieldOn ? AppColors.shield : AppColors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 28),

        // Shield hero card
        AnimatedBuilder(
          animation: _pulseController,
          builder: (context, child) {
            final opacity = 0.08 + (_pulseController.value * 0.06);
            return Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.shield.withOpacity(0.9),
                    AppColors.accent.withOpacity(0.85),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.shield.withOpacity(opacity),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.verified_user, size: 32, color: Colors.white),
                      const Spacer(),
                      Switch(
                        value: _shieldOn,
                        onChanged: (v) => setState(() => _shieldOn = v),
                        activeColor: Colors.white,
                        activeTrackColor: Colors.white.withOpacity(0.3),
                        inactiveThumbColor: Colors.white,
                        inactiveTrackColor: Colors.white.withOpacity(0.15),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _shieldOn ? 'You\'re protected' : 'Shield is paused',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w300,
                      color: Colors.white,
                      fontFamily: 'Georgia',
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _shieldOn
                        ? 'EduGuard is scanning messages in real time'
                        : 'Turn on the shield to resume protection',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white.withOpacity(0.75),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 24),

        // Stats row
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.block,
                iconColor: AppColors.danger,
                iconBg: AppColors.dangerBg,
                value: '3',
                label: 'Scams blocked',
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _StatCard(
                icon: Icons.link,
                iconColor: AppColors.accent,
                iconBg: AppColors.accentLight,
                value: '12',
                label: 'Links scanned',
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _StatCard(
                icon: Icons.chat_bubble_outline,
                iconColor: AppColors.shield,
                iconBg: AppColors.shieldLight,
                value: '47',
                label: 'Msgs checked',
              ),
            ),
          ],
        ),
        const SizedBox(height: 28),

        // Recent activity header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Recent activity',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.black,
              ),
            ),
            Text(
              'View all',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.accent,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        _ActivityCard(
          title: 'Phishing link blocked',
          desc: 'Fake scholarship form on Telegram',
          risk: 'high',
          time: '2m ago',
          confidence: 94,
        ),
        const SizedBox(height: 8),
        _ActivityCard(
          title: 'Link verified safe',
          desc: 'Official MOE portal (moe.gov.sg)',
          risk: 'safe',
          time: '15m ago',
          confidence: 98,
        ),
        const SizedBox(height: 8),
        _ActivityCard(
          title: 'Suspicious message flagged',
          desc: '"Earn \$500/day" job offer in WhatsApp group',
          risk: 'medium',
          time: '1h ago',
          confidence: 67,
        ),
        const SizedBox(height: 8),
        _ActivityCard(
          title: 'Fake certificate scam',
          desc: '"AI Professional Cert, only \$50" on Telegram',
          risk: 'high',
          time: '3h ago',
          confidence: 92,
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor, iconBg;
  final String value, label;

  const _StatCard({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: iconColor),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppColors.black,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(fontSize: 11, color: AppColors.grey),
          ),
        ],
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  final String title, desc, risk, time;
  final int confidence;

  const _ActivityCard({
    required this.title,
    required this.desc,
    required this.risk,
    required this.time,
    required this.confidence,
  });

  @override
  Widget build(BuildContext context) {
    final isHigh = risk == 'high';
    final isMed = risk == 'medium';
    final isSafe = risk == 'safe';

    final Color riskColor = isHigh
        ? AppColors.danger
        : isMed
            ? AppColors.warning
            : AppColors.safe;
    final Color riskBg = isHigh
        ? AppColors.dangerBg
        : isMed
            ? AppColors.warningBg
            : AppColors.safeBg;
    final String riskLabel = isHigh
        ? 'High risk'
        : isMed
            ? 'Medium'
            : 'Safe';

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: riskBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              isSafe ? Icons.check_circle_outline : Icons.warning_amber_rounded,
              size: 18,
              color: riskColor,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.black,
                        ),
                      ),
                    ),
                    Text(time, style: TextStyle(fontSize: 10, color: AppColors.grey)),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  desc,
                  style: TextStyle(fontSize: 12, color: AppColors.grey),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: riskBg,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        riskLabel,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: riskColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '$confidence% confidence',
                      style: TextStyle(fontSize: 10, color: AppColors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
