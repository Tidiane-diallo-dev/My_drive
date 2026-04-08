import 'package:flutter/material.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 4, 55, 5),
        foregroundColor: Colors.white,
        title: const Text("App Drive"),
        centerTitle: true,
       // leading: Icon(Icons.person),
       leading: IconButton(
        icon: const Icon(Icons.person),
        onPressed: (){
          //Instruction pour naviguer vers la page d'accueil
          print("C'est la page de profil");
          Navigator.pushNamed(context, "/profil");
        } ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: "Recherche",
            onPressed: (){
              //Instruction pour naviguer vars a page de recherche
              print("La Page de recherche");
            },
            ),
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: "Parametres",
            onPressed: (){
              //Instruction pour naviguer vars a page de parametres
              print("La Page de Parametres");
            },
            ),
        ],
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            Text("Bienvenue sur Drive!"),
            Text("C'est la page d'accueil"),
          ],
        ),
      ),
    );
  }
}