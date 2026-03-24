import 'package:flutter/material.dart';
import '../theme.dart';

class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final alerts = [
      _Alert(
        'Fake ASEAN Scholarship Portal',
        'Mimics official ASEAN Foundation site. Collects banking info under the guise of processing scholarship fees.',
        'high',
        'Telegram',
        '10m ago',
        94,
        12,
      ),
      _Alert(
        '"Online Tutor" Task Scam',
        'Requires \$200 upfront deposit for fake tutoring job listings targeting poly students.',
        'med',
        'WhatsApp',
        '1h ago',
        67,
        8,
      ),
      _Alert(
        'Fake University Login Page',
        'Phishing page stealing student portal credentials. URL mimics real .edu.sg domain.',
        'high',
        'Email',
        '3h ago',
        91,
        23,
      ),
      _Alert(
        '"AI Certificate" Diploma Mill',
        'Recycled free content behind paywall. Not accredited by any institution.',
        'high',
        'Telegram',
        '5h ago',
        89,
        31,
      ),
      _Alert(
        'Suspicious Course Discount Ad',
        'Instagram ad redirecting to unfamiliar payment page with no refund policy.',
        'low',
        'Instagram',
        '8h ago',
        42,
        3,
      ),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
      children: [
        Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: AppColors.dangerBg,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(Icons.notifications, size: 16, color: AppColors.danger),
            ),
            const SizedBox(width: 8),
            Text(
              'ALERTS',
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
          'Threat feed',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w300,
            color: AppColors.black,
            fontFamily: 'Georgia',
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Community-reported scams targeting ASEAN youth',
          style: TextStyle(fontSize: 13, color: AppColors.grey),
        ),
        const SizedBox(height: 16),

        // Community stats bar
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.accentLight,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _MiniStat('247', 'Reports today'),
              Container(width: 1, height: 24, color: AppColors.accent.withOpacity(0.2)),
              _MiniStat('1,842', 'Total patterns'),
              Container(width: 1, height: 24, color: AppColors.accent.withOpacity(0.2)),
              _MiniStat('4', 'Countries'),
            ],
          ),
        ),
        const SizedBox(height: 20),

        ...alerts.map(
          (alert) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _AlertCard(alert: alert),
          ),
        ),
      ],
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String value, label;
  const _MiniStat(this.value, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.accent,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(fontSize: 10, color: AppColors.accent.withOpacity(0.7)),
        ),
      ],
    );
  }
}

class _Alert {
  final String title, desc, severity, platform, time;
  final int confidence, reports;
  _Alert(this.title, this.desc, this.severity, this.platform, this.time,
      this.confidence, this.reports);
}

class _AlertCard extends StatelessWidget {
  final _Alert alert;

  const _AlertCard({required this.alert});

  @override
  Widget build(BuildContext context) {
    final isHigh = alert.severity == 'high';
    final isMed = alert.severity == 'med';
    
    final Color riskColor = isHigh
        ? AppColors.danger
        : isMed
            ? AppColors.warning
            : AppColors.grey;
    final Color riskBg = isHigh
        ? AppColors.dangerBg
        : isMed
            ? AppColors.warningBg
            : AppColors.lightGrey;
    final String riskLabel = isHigh
        ? 'High risk'
        : isMed
            ? 'Medium'
            : 'Low';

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
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: riskBg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  isHigh ? Icons.dangerous_outlined : Icons.warning_amber_rounded,
                  size: 16,
                  color: riskColor,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      alert.title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      alert.desc,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.grey,
                        height: 1.5,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Text(
                alert.time,
                style: TextStyle(fontSize: 10, color: AppColors.grey),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _Chip(label: riskLabel, color: riskColor, bg: riskBg),
              const SizedBox(width: 6),
              _Chip(
                label: alert.platform,
                color: AppColors.grey,
                bg: AppColors.lightGrey,
              ),
              const SizedBox(width: 6),
              _Chip(
                label: '${alert.confidence}%',
                color: AppColors.accent,
                bg: AppColors.accentLight,
              ),
              const Spacer(),
              Icon(Icons.people_outline, size: 12, color: AppColors.grey),
              const SizedBox(width: 4),
              Text(
                '${alert.reports} reports',
                style: TextStyle(fontSize: 10, color: AppColors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final Color color, bg;

  const _Chip({required this.label, required this.color, required this.bg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
