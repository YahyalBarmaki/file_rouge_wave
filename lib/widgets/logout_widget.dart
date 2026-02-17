import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LogoutWidget extends StatelessWidget {
  final VoidCallback onTap;
  const LogoutWidget({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),

      ),
      child: InkWell(
        onTap: onTap,
        child: Row(

          children: [
            const Icon(Icons.logout, size: 35),
            const SizedBox(width: 10),
            Text("Se déconnecter(77 123 45 67)",
                style: GoogleFonts.dmSans(
                  color: Colors.black,
                  fontSize: 14,
                )),

          ],
        ),
      ),
    );
  }
}
