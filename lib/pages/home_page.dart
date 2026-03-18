import 'package:flutter/material.dart';
import '../theme.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _shieldOn = true;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 10),
      children: [
        // Top bar
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Edu Shield',
              style: TextStyle(
                fontSize: 11,
                color: AppColors.grey,
                fontWeight: FontWeight.w500,
                letterSpacing: 1,
              ),
            ),
            Icon(Icons.menu, size: 18, color: AppColors.grey),
          ],
        ),
        const SizedBox(height: 24),

        // Greeting
        Text(
          'Hi! 👋',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w300,
            color: AppColors.black,
            fontFamily: 'Georgia',
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'You\'re protected today.',
          style: TextStyle(fontSize: 14, color: AppColors.grey),
        ),
        const SizedBox(height: 28),

        // Shield status card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Icon(
                Icons.verified_user_outlined,
                size: 28,
                color: AppColors.black,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Background Shield',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.black,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _shieldOn ? 'Monitoring active' : 'Protection paused',
                      style: TextStyle(fontSize: 12, color: AppColors.grey),
                    ),
                  ],
                ),
              ),
              Switch(
                value: _shieldOn,
                onChanged: (v) => setState(() => _shieldOn = v),
                activeColor: Colors.white,
                activeTrackColor: AppColors.black,
                inactiveThumbColor: Colors.white,
                inactiveTrackColor: AppColors.border,
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),

        // This week
        Text(
          'This week',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.black,
            letterSpacing: 0.3,
          ),
        ),
        const SizedBox(height: 12),
        _StatRow(label: 'Scams blocked', value: 3, max: 10, showDivider: true),
        _StatRow(label: 'Links scanned', value: 12, max: 20, showDivider: true),
        _StatRow(
          label: 'Messages checked',
          value: 47,
          max: 60,
          showDivider: false,
        ),
        const SizedBox(height: 28),

        // Recent activity
        Text(
          'Recent activity',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.black,
            letterSpacing: 0.3,
          ),
        ),
        const SizedBox(height: 12),
        _ActivityItem(
          title: 'Phishing link blocked',
          desc: 'Fake scholarship form on Telegram',
          safe: false,
          time: '2m ago',
          showDivider: true,
        ),
        _ActivityItem(
          title: 'Link verified safe',
          desc: 'Official MOE portal',
          safe: true,
          time: '15m ago',
          showDivider: true,
        ),
        _ActivityItem(
          title: 'Suspicious message flagged',
          desc: '"Earn \$500/day" in WhatsApp group',
          safe: false,
          time: '1h ago',
          showDivider: false,
        ),
      ],
    );
  }
}

class _StatRow extends StatelessWidget {
  final String label;
  final int value;
  final int max;
  final bool showDivider;

  const _StatRow({
    required this.label,
    required this.value,
    required this.max,
    required this.showDivider,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        border: showDivider
            ? Border(bottom: BorderSide(color: AppColors.border))
            : null,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(fontSize: 13, color: AppColors.black),
            ),
          ),
          SizedBox(
            width: 120,
            height: 6,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: LinearProgressIndicator(
                value: value / max,
                backgroundColor: AppColors.lightGrey,
                valueColor: AlwaysStoppedAnimation(AppColors.black),
              ),
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 28,
            child: Text(
              '$value',
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivityItem extends StatelessWidget {
  final String title, desc, time;
  final bool safe, showDivider;

  const _ActivityItem({
    required this.title,
    required this.desc,
    required this.safe,
    required this.time,
    required this.showDivider,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 13),
      decoration: BoxDecoration(
        border: showDivider
            ? Border(bottom: BorderSide(color: AppColors.border))
            : null,
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: safe ? AppColors.safeText : AppColors.dangerText,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColors.black,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  desc,
                  style: TextStyle(fontSize: 11, color: AppColors.grey),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Text(time, style: TextStyle(fontSize: 10, color: AppColors.grey)),
        ],
      ),
    );
  }
}
