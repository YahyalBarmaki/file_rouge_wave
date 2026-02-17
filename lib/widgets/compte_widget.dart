import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CompteWidget extends StatelessWidget {
  final VoidCallback onTap;
  const CompteWidget({super.key, required this.onTap});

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
            const Icon(Icons.sim_card, size: 35),
            const SizedBox(width: 10),
            Text("Ajouter un autre compte",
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
