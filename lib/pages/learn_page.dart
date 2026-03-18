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
      'You get a Telegram message: "Congrats! You won an ASEAN study grant. Click here to claim." What do you do?';
  final _options = [
    _Option('Click to claim immediately', false),
    _Option('Verify on the official ASEAN website', true),
    _Option('Forward to friends', false),
    _Option('Reply with your details', false),
  ];

  final _modules = [
    _Module('Telegram scams', 'How scammers target student groups', 0.75),
    _Module('Fake scholarships', 'Red flags in scholarship offers', 0.40),
    _Module('Phishing emails', 'Spot suspicious emails & links', 0.0),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 10),
      children: [
        Text(
          'LEARN',
          style: TextStyle(
            fontSize: 11,
            color: AppColors.grey,
            fontWeight: FontWeight.w500,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Stay sharp',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w300,
            color: AppColors.black,
            fontFamily: 'Georgia',
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Learn how to spot scams',
          style: TextStyle(fontSize: 13, color: AppColors.grey),
        ),
        const SizedBox(height: 28),

        // Quiz card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
          ),
          child: _quizStarted ? _buildQuiz() : _buildQuizStart(),
        ),
        const SizedBox(height: 28),

        // Guides
        Text(
          'Guides',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.black,
            letterSpacing: 0.3,
          ),
        ),
        const SizedBox(height: 12),
        ..._modules.asMap().entries.map(
          (e) => _ModuleTile(
            module: e.value,
            showDivider: e.key < _modules.length - 1,
          ),
        ),
      ],
    );
  }

  Widget _buildQuizStart() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Daily quiz',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: AppColors.black,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Test your scam awareness',
          style: TextStyle(fontSize: 12, color: AppColors.grey),
        ),
        const SizedBox(height: 16),
        ElevatedButton.icon(
          onPressed: () => setState(() => _quizStarted = true),
          icon: const Text('Start'),
          label: const Icon(Icons.arrow_forward, size: 16),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.black,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            elevation: 0,
          ),
        ),
      ],
    );
  }

  Widget _buildQuiz() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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

          if (_selected != null) {
            if (opt.correct) {
              borderColor = const Color(0xFFB0D8B8);
              bgColor = AppColors.safeBg;
              textColor = AppColors.safeText;
            } else if (_selected == i) {
              borderColor = const Color(0xFFF0C0C0);
              bgColor = AppColors.dangerBg;
              textColor = AppColors.dangerText;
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
              child: Text(
                opt.text,
                style: TextStyle(fontSize: 13, color: textColor),
              ),
            ),
          );
        }),
        if (_selected != null) ...[
          const SizedBox(height: 10),
          Text(
            _options[_selected!].correct
                ? '✓ Correct! Always verify through official sources.'
                : '✗ Not quite. Always verify through official channels first.',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: _options[_selected!].correct
                  ? AppColors.safeText
                  : AppColors.dangerText,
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
  _Module(this.title, this.desc, this.progress);
}

class _ModuleTile extends StatelessWidget {
  final _Module module;
  final bool showDivider;

  const _ModuleTile({required this.module, required this.showDivider});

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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  module.title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColors.black,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  module.desc,
                  style: TextStyle(fontSize: 11, color: AppColors.grey),
                ),
              ],
            ),
          ),
          if (module.progress > 0)
            SizedBox(
              width: 40,
              height: 40,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CircularProgressIndicator(
                    value: module.progress,
                    strokeWidth: 3,
                    backgroundColor: AppColors.lightGrey,
                    valueColor: AlwaysStoppedAnimation(AppColors.black),
                  ),
                  Text(
                    '${(module.progress * 100).toInt()}%',
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                      color: AppColors.black,
                    ),
                  ),
                ],
              ),
            )
          else
            Icon(Icons.chevron_right, size: 18, color: AppColors.grey),
        ],
      ),
    );
  }
}
