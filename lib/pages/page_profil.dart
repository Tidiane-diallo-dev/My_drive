import 'package:flutter/material.dart';

class PageProfil extends StatelessWidget {
  const PageProfil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //Pour avoir les boutton de menu a droite
       endDrawer: Drawer(
        //les proprietees de Drawer (colonnes) 

       /*Une colonne*/  child: ListView(
          children: [
            SizedBox(
              height: 80,
              child: DrawerHeader(
                decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 5, 116, 18),
                ),
              
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset("""
assets/images/diallo-tidiane.jpg"""),
                    const Text(
                      "Menu",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize:  20,
                      fontWeight: FontWeight.bold)
                    ),
                  ],
                ),
              
                ),
            ),
            // Pour mettre l'espace entre les elements on utilise les deux choix: 
            // 1.  Divider(color: Colors.white,)
             // Divider(color: Colors.white,),
             // 2.  SizedBox(height: 15),
             SizedBox(height: 15),
              ListTile(
                tileColor: Colors.amber,
                title: const Text("Accueil", style: TextStyle(color: Colors.blue)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.pushNamed(context,"/accueil");
                },
                
                
              ),

              ListTile(
                title: const Text("Parametres", style: TextStyle(color: Colors.blue),),
                trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                  Navigator.pushNamed(context,"/parametres");
                },
              
              ),

          ],

        ),
        
        ),
      appBar: AppBar(
        title: const Text("Profil"),
      ),

      body:const  Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Page profil"),
          ],

        ),

      ),

    );
    
  }

}