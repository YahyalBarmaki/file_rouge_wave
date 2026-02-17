import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PartagerWidget extends StatelessWidget {
  final VoidCallback onTap;

  const PartagerWidget({super.key, required this.onTap});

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
        child: Column(
          children: [
            InkWell(
              onTap: onTap,
              child: Row(
                children: [
                  const Icon(Icons.share, size: 35),
                  const SizedBox(width: 10),
                  Text("Inviter un ami à rejoindre Wave",
                      style: GoogleFonts.dmSans(
                        color: Colors.black,
                        fontSize: 14,
                      )),
                ],
              ),
            ),
            InkWell(
              onTap: onTap,
              child: Row(children: [
                const Icon(Icons.auto_awesome, size: 35),
                const SizedBox(width: 10),
                Text("Utiliser le promotionnel",
                    style: GoogleFonts.dmSans(
                      color: Colors.black,
                      fontSize: 14,
                    )),
              ]),
            )
          ],
        ));
  }
}
