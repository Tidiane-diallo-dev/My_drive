import "package:flutter/material.dart";
import "package:my_drive/pages/page_accueil.dart";
import "package:my_drive/pages/page_parametres.dart";
import "package:my_drive/pages/page_profil.dart";
void main(){
  runApp(const MonApplication());
}
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      
      title: "Mon Premiere Application Drive",
      home: PageAccueil(),
      routes: {
        "/accueil": (context) => PageAccueil(),
        "/profil": (context) => PageProfil(),
        "/parametres": (context) => PageParametres(),
        

      },
      onUnknownRoute: (context) => MaterialPageRoute(
        builder: (context) => PageAccueil()
        ),

    );
    
  }
}