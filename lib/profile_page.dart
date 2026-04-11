import 'package:flutter/material.dart';

void main() {
  runApp(const ProfilePage());
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: const HomePage());
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔹 HEADER (FULL WIDTH)
            Container(
              height: 60,
              width: double.infinity,
              color: Colors.grey[400],
              child: Row(
                children: const [
                  SizedBox(width: 18),
                  CircleAvatar(radius: 7, backgroundColor: Colors.white),
                  SizedBox(width: 5),
                  CircleAvatar(radius: 7, backgroundColor: Colors.white),
                  SizedBox(width: 5),
                  CircleAvatar(radius: 7, backgroundColor: Colors.white),
                ],
              ),
            ),

            /// 🔹 CONTENT (PAKAI PADDING)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),

                    /// 🔹 2 CARD ATAS
                    Row(
                      children: [
                        Expanded(child: buildCard()),
                        const SizedBox(width: 16),
                        Expanded(child: buildCard()),
                      ],
                    ),

                    const SizedBox(height: 40),

                    /// 🔹 3 MENU BOX
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [buildMenuBox(), buildMenuBox(), buildMenuBox()],
                    ),

                    const SizedBox(height: 20),

                    /// 🔹 TEXT LIST
                    buildTextLine(),
                    buildTextLine(),
                    buildTextLine(),
                    const SizedBox(height: 10),
                    buildLongText(),
                    buildHalfText(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔸 CARD ATAS
  Widget buildCard() {
    return Container(
      height: 150,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black54),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Center(child: Icon(Icons.image, size: 40)),
    );
  }

  /// 🔸 MENU BOX
  Widget buildMenuBox() {
    return Column(
      children: [
        Container(
          width: 80,
          height: 70,
          decoration: BoxDecoration(color: Colors.orange, borderRadius: BorderRadius.circular(10)),
        ),
        const SizedBox(height: 10),
        buildTextLine(width: 80),
        buildTextLine(width: 80),
      ],
    );
  }

  /// 🔸 TEXT LINE
  Widget buildTextLine({double width = double.infinity}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      width: width,
      height: 10,
      color: Colors.grey[400],
    );
  }

  /// 🔸 TEXT PANJANG
  Widget buildLongText() {
    return Column(children: List.generate(2, (index) => buildTextLine()));
  }

  Widget buildHalfText() {
    return Row(
      children: [
        Expanded(child: buildTextLine()),
        const SizedBox(width: 185),
      ],
    );
  }
}
