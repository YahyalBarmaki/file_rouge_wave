import 'package:file_rouge_wave/screens/Logout_screen.dart';
import 'package:file_rouge_wave/screens/Security_screen.dart';
import 'package:file_rouge_wave/screens/partager_detail_screen.dart';
import 'package:file_rouge_wave/screens/setting_detail_screen.dart';
import 'package:file_rouge_wave/screens/support_detail_screen.dart';
import 'package:file_rouge_wave/widgets/compte_widget.dart';
import 'package:file_rouge_wave/widgets/logout_widget.dart';
import 'package:file_rouge_wave/widgets/partager_widget.dart';
import 'package:file_rouge_wave/widgets/security_widget.dart';
import 'package:file_rouge_wave/widgets/support_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paramètres'),
        centerTitle: false,
      ),
      body: CustomScrollView(slivers: [
        SliverToBoxAdapter(
            child: Container(
          padding: EdgeInsets.only(top: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  padding: EdgeInsets.only(left: 17), child: Text("Compte")),
              const SizedBox(height: 7),
              CompteWidget(onTap: () {
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                        builder: (context) => SettingDetailScreen()),
                    (route) => true);
              }),
              const SizedBox(height: 10),
              Container(
                  padding: EdgeInsets.only(left: 17), child: Text("Partager")),
              const SizedBox(height: 7),
              PartagerWidget(onTap: () {
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                        builder: (context) => PartagerDetailScreen()),
                    (route) => true);
              }),
              const SizedBox(height: 10),
              Container(
                  padding: EdgeInsets.only(left: 17), child: Text("Support")),
              const SizedBox(height: 7),
              SupportWidget(onTap: () {
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                        builder: (context) => SupportDetailScreen()),
                    (route) => true);
              }),
              Container(
                  padding: EdgeInsets.only(left: 17), child: Text("Sécurité")),
              const SizedBox(height: 7),
              SecurityWidget(onTap: () {
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => SecurityScreen()),
                    (route) => true);
              }),
              Container(
                  padding: EdgeInsets.only(left: 17), child: Text("Sécurité")),
              const SizedBox(height: 7),
              LogoutWidget(onTap: () {
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => LogoutScreen()),
                    (route) => true);
              }),
              const SizedBox(height: 15),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 100,
                  vertical: 14,
                ),
                child: Column(
                  
                  children: [
                    Text("wave digital finance",
                        style: GoogleFonts.dmSans(
                          color: Colors.grey,
                          fontSize: 14,
                        )),
                    Text("Version 26.02.11",
                        style: GoogleFonts.dmSans(
                          color: Colors.grey,
                          fontSize: 14,
                        )),
                    Text("Condition Général",
                        style: GoogleFonts.dmSans(
                          color: Colors.grey,
                          fontSize: 14,
                        )),
                    Text("Fermer mon compte",
                        style: GoogleFonts.dmSans(
                          color: Colors.grey,
                          fontSize: 14,
                        )),
                  ],
                ),
              )
            ],
          ),
        ))
      ]),
    );
  }
}
