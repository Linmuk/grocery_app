import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grocery_app/pages/home_page.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(   //  keeps content inside safe area (notches, status bar)
        child: Column(
          children: [
            // Image made flexible so it resizes nicely
            Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                child: Image.asset(
                  "assets/images/grosery.png",
                  fit: BoxFit.contain, //  keeps proportions
                ),
              ),
            ),

            // Title text
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12),
              child: Text(
                "We deliver groceries at your doorstep",
                textAlign: TextAlign.center,
                style: GoogleFonts.notoSerif(
                  fontSize: 28, // reduced a bit for better fit
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Subtitle
            Text(
              "Fresh items everyday",
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 16,
              ),
            ),

            const Spacer(),

            // Get Started button
            Padding(
              padding: const EdgeInsets.only(bottom: 40),
              child: GestureDetector(
                onTap: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) {
                    return const HomePage();
                  }),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(77, 172, 36, 1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  child: const Text(
                    "Get Started",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
