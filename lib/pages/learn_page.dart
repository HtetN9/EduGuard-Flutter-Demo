import 'package:flutter/material.dart';
import '../theme.dart';

class LearnPage extends StatefulWidget {
  const LearnPage({super.key});

  @override
  State<LearnPage> createState() => _LearnPageState();
}

class _LearnPageState extends State<LearnPage> {
  bool _quizStarted = false;
  int? _selected;

  final _question =
      'You get a Telegram message: "Congrats! You won an ASEAN study grant. Click here to claim within 24 hours." What should you do?';
  final _options = [
    _Option('Click the link immediately before it expires', false),
    _Option('Verify on the official ASEAN Foundation website first', true),
    _Option('Forward to friends so they can claim too', false),
    _Option('Reply with your bank details to receive the grant', false),
  ];

  final _modules = [
    _Module(
      'Education scams on Telegram',
      'How scammers target student groups with fake courses and certificates',
      0.75,
      Icons.chat_bubble_outline,
      AppColors.accent,
    ),
    _Module(
      'Fake scholarships',
      'Red flags in scholarship offers: urgency, upfront fees, and unverified sources',
      0.40,
      Icons.school_outlined,
      AppColors.warning,
    ),
    _Module(
      'Diploma mills',
      'How to spot fake accreditation and worthless certificates',
      0.15,
      Icons.workspace_premium_outlined,
      AppColors.danger,
    ),
    _Module(
      'Job training scams',
      'Why legitimate employers never ask you to pay to get hired',
      0.0,
      Icons.work_outline,
      AppColors.shield,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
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
              child: Icon(Icons.menu_book, size: 16, color: AppColors.shield),
            ),
            const SizedBox(width: 8),
            Text(
              'LEARN',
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
          'Stay sharp',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w300,
            color: AppColors.black,
            fontFamily: 'Georgia',
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Build your scam detection skills',
          style: TextStyle(fontSize: 13, color: AppColors.grey),
        ),
        const SizedBox(height: 20),

        // Scam Vaccine progress
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.shield.withOpacity(0.9),
                AppColors.accent.withOpacity(0.85),
              ],
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.emoji_events_outlined, size: 24, color: Colors.white),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Scam Vaccine',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '3 of 5 modules completed',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withOpacity(0.75),
                      ),
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: 0.6,
                        backgroundColor: Colors.white.withOpacity(0.2),
                        valueColor: AlwaysStoppedAnimation(Colors.white),
                        minHeight: 5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Quiz card
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
          ),
          child: _quizStarted ? _buildQuiz() : _buildQuizStart(),
        ),
        const SizedBox(height: 24),

        // Guides header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Guides',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.black,
              ),
            ),
            Text(
              '${_modules.where((m) => m.progress >= 1.0).length}/${_modules.length} done',
              style: TextStyle(fontSize: 12, color: AppColors.grey),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ..._modules.map(
          (module) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _ModuleCard(module: module),
          ),
        ),
      ],
    );
  }

  Widget _buildQuizStart() {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppColors.warningBg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(Icons.quiz_outlined, size: 22, color: AppColors.warning),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Daily quiz',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Test your scam awareness',
                style: TextStyle(fontSize: 12, color: AppColors.grey),
              ),
            ],
          ),
        ),
        ElevatedButton(
          onPressed: () => setState(() => _quizStarted = true),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.black,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            elevation: 0,
          ),
          child: Text('Start', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }

  Widget _buildQuiz() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.quiz_outlined, size: 18, color: AppColors.warning),
            const SizedBox(width: 8),
            Text(
              'Daily quiz',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.warning,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          _question,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: AppColors.black,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 16),
        ..._options.asMap().entries.map((e) {
          final i = e.key;
          final opt = e.value;

          Color borderColor = AppColors.border;
          Color bgColor = Colors.transparent;
          Color textColor = AppColors.black;
          IconData? trailingIcon;

          if (_selected != null) {
            if (opt.correct) {
              borderColor = AppColors.safe.withOpacity(0.4);
              bgColor = AppColors.safeBg;
              textColor = AppColors.safe;
              trailingIcon = Icons.check_circle;
            } else if (_selected == i) {
              borderColor = AppColors.danger.withOpacity(0.4);
              bgColor = AppColors.dangerBg;
              textColor = AppColors.danger;
              trailingIcon = Icons.cancel;
            } else {
              textColor = AppColors.grey;
            }
          }

          return GestureDetector(
            onTap: _selected == null
                ? () => setState(() => _selected = i)
                : null,
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 6),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: borderColor),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      opt.text,
                      style: TextStyle(fontSize: 13, color: textColor),
                    ),
                  ),
                  if (trailingIcon != null)
                    Icon(trailingIcon, size: 18, color: textColor),
                ],
              ),
            ),
          );
        }),
        if (_selected != null) ...[
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _options[_selected!].correct ? AppColors.safeBg : AppColors.dangerBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              _options[_selected!].correct
                  ? 'Correct! Always verify grants through the official website. Legitimate grants never expire in 24 hours.'
                  : 'Not quite. Scammers use urgency ("24 hours") to pressure you. Always verify through official channels first.',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: _options[_selected!].correct
                    ? AppColors.safe
                    : AppColors.danger,
                height: 1.5,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _Option {
  final String text;
  final bool correct;
  _Option(this.text, this.correct);
}

class _Module {
  final String title, desc;
  final double progress;
  final IconData icon;
  final Color color;
  _Module(this.title, this.desc, this.progress, this.icon, this.color);
}

class _ModuleCard extends StatelessWidget {
  final _Module module;

  const _ModuleCard({required this.module});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: module.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(module.icon, size: 20, color: module.color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  module.title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  module.desc,
                  style: TextStyle(fontSize: 11, color: AppColors.grey),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (module.progress > 0) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(3),
                          child: LinearProgressIndicator(
                            value: module.progress,
                            backgroundColor: AppColors.lightGrey,
                            valueColor: AlwaysStoppedAnimation(module.color),
                            minHeight: 4,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${(module.progress * 100).toInt()}%',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: module.color,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          if (module.progress == 0)
            Icon(Icons.chevron_right, size: 18, color: AppColors.grey),
        ],
      ),
    );
  }
}
