import 'package:flutter/material.dart';
import '../theme.dart';

class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final alerts = [
      _Alert(
        'Fake ASEAN Scholarship Portal',
        'Mimics official ASEAN foundation site. Collects banking info.',
        'high',
        'Telegram',
        '10m ago',
      ),
      _Alert(
        '"Online Tutor" Task Scam',
        'Requires \$200 upfront deposit for fake tutoring jobs.',
        'med',
        'WhatsApp',
        '1h ago',
      ),
      _Alert(
        'Fake University Login Page',
        'Phishing page stealing student portal credentials.',
        'high',
        'Email',
        '3h ago',
      ),
      _Alert(
        'Fake Course Discounts',
        'Ads redirecting to payment harvesting sites.',
        'low',
        'Instagram',
        '5h ago',
      ),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 10),
      children: [
        Text(
          'ALERTS',
          style: TextStyle(
            fontSize: 11,
            color: AppColors.grey,
            fontWeight: FontWeight.w500,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Recent scams',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w300,
            color: AppColors.black,
            fontFamily: 'Georgia',
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Threats reported near you',
          style: TextStyle(fontSize: 13, color: AppColors.grey),
        ),
        const SizedBox(height: 24),
        ...alerts.asMap().entries.map(
          (e) => _AlertTile(
            alert: e.value,
            showDivider: e.key < alerts.length - 1,
          ),
        ),
      ],
    );
  }
}

class _Alert {
  final String title, desc, severity, platform, time;
  _Alert(this.title, this.desc, this.severity, this.platform, this.time);
}

class _AlertTile extends StatelessWidget {
  final _Alert alert;
  final bool showDivider;

  const _AlertTile({required this.alert, required this.showDivider});

  @override
  Widget build(BuildContext context) {
    final isHigh = alert.severity == 'high';
    final severityLabel = isHigh
        ? 'High risk'
        : alert.severity == 'med'
        ? 'Medium'
        : 'Low';

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        border: showDivider
            ? Border(bottom: BorderSide(color: AppColors.border))
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  alert.title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.black,
                  ),
                ),
              ),
              Text(
                alert.time,
                style: TextStyle(fontSize: 10, color: AppColors.grey),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            alert.desc,
            style: TextStyle(fontSize: 12, color: AppColors.grey, height: 1.5),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _Chip(
                label: severityLabel,
                color: isHigh ? AppColors.dangerText : AppColors.grey,
                bg: isHigh ? AppColors.dangerBg : AppColors.lightGrey,
              ),
              const SizedBox(width: 8),
              _Chip(
                label: alert.platform,
                color: AppColors.grey,
                bg: AppColors.lightGrey,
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
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
    );
  }
}
