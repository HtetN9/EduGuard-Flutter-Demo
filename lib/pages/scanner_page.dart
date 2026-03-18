import 'package:flutter/material.dart';
import '../theme.dart';

class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  final _controller = TextEditingController();
  bool _scanning = false;
  _ScanResult? _result;

  final _examples = [
    'https://free-scholarship-apply.xyz/form',
    'https://www.moe.gov.sg/admissions',
  ];

  void _scan() async {
    if (_controller.text.isEmpty) return;
    setState(() {
      _scanning = true;
      _result = null;
    });

    await Future.delayed(const Duration(milliseconds: 1800));

    final url = _controller.text.toLowerCase();
    final isBad =
        url.contains('free') ||
        url.contains('scholarship-apply') ||
        url.contains('earn');

    setState(() {
      _scanning = false;
      _result = isBad
          ? _ScanResult(
              safe: false,
              reasons: [
                'Domain registered 2 days ago',
                'No SSL certificate',
                'Matches phishing pattern',
              ],
            )
          : _ScanResult(
              safe: true,
              reasons: [
                'Valid SSL certificate',
                'Domain age > 2 years',
                'Trusted institution',
              ],
            );
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 10),
      children: [
        Text(
          'SCANNER',
          style: TextStyle(
            fontSize: 11,
            color: AppColors.grey,
            fontWeight: FontWeight.w500,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Check a link',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w300,
            color: AppColors.black,
            fontFamily: 'Georgia',
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Paste any suspicious URL to verify',
          style: TextStyle(fontSize: 13, color: AppColors.grey),
        ),
        const SizedBox(height: 24),

        // Input row
        Container(
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          padding: const EdgeInsets.only(left: 14, right: 4, top: 4, bottom: 4),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  style: TextStyle(fontSize: 13, color: AppColors.black),
                  decoration: InputDecoration(
                    hintText: 'Paste URL here...',
                    hintStyle: TextStyle(color: AppColors.grey, fontSize: 13),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: _scanning ? null : _scan,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.black,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  elevation: 0,
                ),
                child: Text(
                  _scanning ? '...' : 'Scan',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Examples
        Text(
          'Try an example',
          style: TextStyle(
            fontSize: 11,
            color: AppColors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        ..._examples.map(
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
              child: Text(
                ex,
                style: TextStyle(fontSize: 12, color: AppColors.black),
              ),
            ),
          ),
        ),

        // Result
        if (_result != null) ...[
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: _result!.safe ? AppColors.safeBg : AppColors.dangerBg,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: _result!.safe
                    ? const Color(0xFFD0E8D8)
                    : const Color(0xFFF0D0D0),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      _result!.safe ? '✓' : '✗',
                      style: TextStyle(
                        fontSize: 22,
                        color: _result!.safe
                            ? AppColors.safeText
                            : AppColors.dangerText,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      _result!.safe ? 'Looks safe' : 'Likely a scam',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: _result!.safe
                            ? AppColors.safeText
                            : AppColors.dangerText,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                ..._result!.reasons.map(
                  (r) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      '${_result!.safe ? "✓" : "✗"}  $r',
                      style: TextStyle(
                        fontSize: 12,
                        color:
                            (_result!.safe
                                    ? AppColors.safeText
                                    : AppColors.dangerText)
                                .withOpacity(0.8),
                      ),
                    ),
                  ),
                ),
                if (!_result!.safe) ...[
                  const SizedBox(height: 14),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.dangerText,
                      side: BorderSide(color: AppColors.dangerText),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                    ),
                    child: const Text(
                      'Report this scam →',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class _ScanResult {
  final bool safe;
  final List<String> reasons;
  _ScanResult({required this.safe, required this.reasons});
}
