import 'package:court_booking2/pages/home_page.dart';
import 'package:court_booking2/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: double.infinity,
                height: 250,
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              SizedBox(height: 30),
              Text(
                "Selamat Datang di Aplikasi Court Booking",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Center(
                child: Text(
                  "Aplikasi ini memudahkan Anda untuk memesan lapangan olahraga dengan cepat dan mudah, dan juga tersedia pinjaman online dengan bunga yang rendah agar memudahkan anda untuk memesan lapangan olahraga",
                  style: GoogleFonts.poppins(
                    color: Colors.grey.shade600,
                    fontSize: 16,
                  ),
                ),
              ),
              SizedBox(height: 20),
              CustomButton(
                textButton: "Get Started",
                onPressedButton: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => HomePage()));
                },
                widthButton: 200,
                heightButton: 50,
              ),
            ],
          ),
        ),
      ),
    );
  }
}