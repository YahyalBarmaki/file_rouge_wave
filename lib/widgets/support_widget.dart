import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SupportWidget extends StatelessWidget {
  final VoidCallback onTap;

  const SupportWidget({super.key, required this.onTap});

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
                  Column(
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.phone, size: 35),
                          const SizedBox(width: 10),
                          Text("Appeler le service cliennt gratuitement",
                              style: GoogleFonts.dmSans(
                                color: Colors.black,
                                fontSize: 14,
                              )),

                        ],
                      ),
                      Container(
                        padding: EdgeInsets.only(right: 80),
                        child: Text("Ouvert jusqu'à 22h",
                            style: GoogleFonts.dmSans(
                              color: Colors.grey,
                              fontSize: 14,
                            )),
                      )
                    ],
                  )
                ],
              ),
            ),
            InkWell(
              onTap: onTap,
              child: Row(children: [
                const Icon(Icons.library_books_sharp, size: 35),
                const SizedBox(width: 10),
                Text("Vérifier votre plafond",
                    style: GoogleFonts.dmSans(
                      color: Colors.black,
                      fontSize: 14,
                    )),
              ]),
            ),
            InkWell(
              onTap: onTap,
              child: Row(children: [
                const Icon(Icons.map, size: 35),
                const SizedBox(width: 10),
                Text("Trouver les agents à proximité",
                    style: GoogleFonts.dmSans(
                      color: Colors.black,
                      fontSize: 14,
                    )),
              ]),
            ),
          ],
        ));
  }
}
