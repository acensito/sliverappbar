import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.deepPurple[100],
        body: CustomScrollView(
          slivers: [
            //sliver app bar
            SliverAppBar(
              backgroundColor: Colors.deepPurple,
              leading: const Icon(Icons.menu),
              // title: const Text('M E D I U P'),
              floating: false, //hace que la app bar aparezca al hacer scroll up
              pinned: true, //hace que la app bar se quede fija en la parte superior
              expandedHeight: 300,
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  color: Colors.pink,
                ),
                title: const Text('M E D I U P'),
              ),
            ),
            //sliver items
            SliverToBoxAdapter(
              child: Padding(padding: const EdgeInsets.all(20.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  height: 400,
                  color: Colors.deepPurple[300],
                ),
                ),
              )
            ),
            SliverToBoxAdapter(
              child: Padding(padding: const EdgeInsets.all(20.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  height: 400,
                  color: Colors.deepPurple[300],
                ),
                ),
              )
            ),
            SliverToBoxAdapter(
              child: Padding(padding: const EdgeInsets.all(20.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  height: 400,
                  color: Colors.deepPurple[300],
                ),
                ),
              )
            ),

          ],
        ),
      ),
    );
  }
}
