import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SecurityWidget extends StatelessWidget {
  final VoidCallback onTap;

  const SecurityWidget({super.key, required this.onTap});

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
                  const Icon(Icons.mobile_off, size: 35),
                  const SizedBox(width: 10),
                  Text("Vos appareils connectés",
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
                const Icon(Icons.security, size: 35),
                const SizedBox(width: 10),
                Text("Modifier votre code secret",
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
