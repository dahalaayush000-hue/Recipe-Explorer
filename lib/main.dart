
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ROOT APPLICATION
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Savour',

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFCC6848),
        ),
      ),

      home: const MyHomePage(title: 'Savour'),
    );
  }
}

// HOME PAGE
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

// HOME PAGE STATE
class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      // APP BAR
      appBar: AppBar(
        backgroundColor: Colors.orange.shade50,
        foregroundColor: Colors.black,

        title: Text(
          widget.title,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        elevation: 0,
      ),

      // BODY
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color:  Colors.orange.shade50 ,

        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // Align children to the start of the column

            children: [

              const SizedBox(height: 20),

              const Text(
                'Discover Delicious Recipes',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color:Colors.black,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Find your next favourite recipe',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 30),

              // SEARCH BAR
              TextField( //New concept: TextField widget for user input
                decoration: InputDecoration(
                  hintText: 'Search for recipes...', // Placeholder text for the search bar
                  prefixIcon: const Icon(Icons.search),// Search icon at the beginning of the search bar
                  filled: true,
                  fillColor: Colors.white,

                  border: OutlineInputBorder( // Outline border for the search bar
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
             
             const SizedBox(height: 30),
             const Text(
                'Popular Recipes',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
             ),



             const SizedBox(height: 10),

             Container(
              width: double.infinity,
              decoration:BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child:Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:[

                  //  popular recipes
                ],
              ),
             ),

            ],
          ),
        ),
      ),
    );
  }
}
