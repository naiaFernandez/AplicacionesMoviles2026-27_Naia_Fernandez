import 'package:flutter/material.dart';

import 'menu_lateral.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pagina principal")),
      drawer: const MenuLateral(),
      body: const Center(child: Text("Parte principal")),
    );
  }
}
