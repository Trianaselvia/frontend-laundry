import 'package:flutter/material.dart';

class PromoScreen extends StatelessWidget {
  const PromoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF00AEEF), Color(0xFF5BB8D8), Color(0xFFD0C9C3)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                    ),
                    const Text(
                      "Promo",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                const Text(
                  "Promo terbaik buat kamu",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),

                const SizedBox(height: 20),

                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        promoCard(
                          title: "Diskon 69%, maks. 27rb",
                          subtitle:
                              "Min. Cuci Setrika 4 kg dan gunakan kode NANAS155",
                          hemat: "Hemat s.d. 27rb",
                          color: const Color(0xFF1EBECC),
                        ),
                        promoCard(
                          title: "Diskon 19%, maks. 7rb",
                          subtitle:
                              "Min. Cuci Basah 4 kg dan gunakan kode HESOYAM",
                          hemat: "Hemat s.d. 7rb",
                          color: const Color(0xFF23D0CB),
                        ),
                        promoCard(
                          title: "Diskon 76%, maks. 43rb",
                          subtitle:
                              "Min. Cuci Cepat 6 kg dan gunakan kode SIGMATOTO",
                          hemat: "Hemat s.d. 43rb",
                          color: const Color(0xFF1FCAD0),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget promoCard({
    required String title,
    required String subtitle,
    required String hemat,
    required Color color,
  }) {
    return CustomPaint(
      painter: DottedCardPainter(color),
      child: Container(
        margin: const EdgeInsets.only(bottom: 22),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // BADGE PROMO
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.85),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                "PROMO DAHSYAT",
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 12),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.9),
                  ),
                  child: const Icon(Icons.percent, size: 20),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(subtitle, style: const TextStyle(fontSize: 13)),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            // DOTTED LINE
            CustomPaint(
              painter: DottedLinePainter(),
              child: const SizedBox(height: 20),
            ),

            const SizedBox(height: 10),

            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  hemat,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//
//  🎨 PAINTER: DOTTED LINE
//
class DottedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.8)
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    double x = 0;
    while (x < size.width) {
      canvas.drawCircle(Offset(x, size.height / 2), 2.2, paint);
      x += 14;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

//
// 🎨 PAINTER: CARD + HALF CIRCLE
//
class DottedCardPainter extends CustomPainter {
  final Color cardColor;

  DottedCardPainter(this.cardColor);

  @override
  void paint(Canvas canvas, Size size) {
    final radius = 22.0;

    final paint = Paint()..color = cardColor.withOpacity(0.9);

    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      const Radius.circular(20),
    );

    canvas.drawRRect(rect, paint);

    final circlePaint = Paint()..color = cardColor.withOpacity(0.9);

    canvas.drawCircle(Offset(0, size.height / 2), radius, circlePaint);
    canvas.drawCircle(Offset(size.width, size.height / 2), radius, circlePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
