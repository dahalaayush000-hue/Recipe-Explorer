import 'package:flutter/material.dart';

import '../widgets/recipe_card.dart';
import '../services/meal_api.dart';
import '../services/meal_exception.dart';

import '../widgets/error_view.dart';
import '../models/meal.dart';

import 'detail_screen.dart';
import '../utilities/constants.dart';

// HOME PAGE
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

// HOME PAGE STATE
class _MyHomePageState extends State<MyHomePage> {
  // DATA FOR THE SCREEN
  List<Meal> meals = []; // recipes from the API, empty until loaded
  bool isLoading = true; // true while waiting for the API
  String? errorMessage; // null = no error, otherwise the message to show
  String searchText = ''; // what the user searched for, '' = show popular recipes

  @override
  void initState() {
    super.initState(); // always call this first
    loadMeals(); // start loading recipes right away
  }

  //----------- LOAD RECIPES FROM THE API
  Future<void> loadMeals() async {
    setState(() {
      isLoading = true; // show the spinner
      errorMessage = null; // clear any old error (needed for Try again)
    });

    try {
            final result = await MealApi().searchMeals(searchText); // '' = popular, otherwise search

      setState(() {
        meals = result;
        isLoading = false;
      });
    } on MealException catch (e) {
      setState(() {
        errorMessage = e.message; // friendly message from MealApi
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (errorMessage != null) {
      //show the full error screen instead of Home
      return ErrorView(
        message: errorMessage!, // ! = it's not null
        onRetry: loadMeals, // Try again = load again
      );
    }

    return Scaffold(
      // APP BAR
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        foregroundColor: kTextColor,

        title: Text(
          widget.title,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),

        elevation: 0,
      ),

      // BODY
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: kBackgroundColor,

        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment
                .start, // Align children to the start of the column

            children: [
              const SizedBox(height: 20),

              const Text(
                'Discover Delicious Recipes',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: kTextColor,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Find your next favourite recipe',
                style: TextStyle(fontSize: 18, color: kTextColor),
              ),

              const SizedBox(height: 30),

              // SEARCH BAR
              TextField(
                //New concept: TextField widget for user input
                onSubmitted: (text) {
                  // runs when the user presses Enter / Search on the keyboard
                  searchText = text.trim();
                  loadMeals();
                },
                decoration: InputDecoration(
                  hintText: 'Search for recipes...', // Placeholder text for the search bar
                  prefixIcon: const Icon(
                    Icons.search,
                  ), // Search icon at the beginning of the search bar
                  filled: true,
                  fillColor: Colors.white,

                  border: OutlineInputBorder(
                    // Outline border for the search bar
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 30),
               Text(// no const anymore: the text now changes
               searchText.isEmpty ? 'Popular Recipes' 
               : 'Search Results for "$searchText"',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: kTextColor,
                ),
              ),

              const SizedBox(height: 10),
              const SizedBox(height: 10),

              // RECIPES: spinner while loading, then the list
              Expanded(
                child: isLoading
                    ? const Center(child: CircularProgressIndicator()) //loading
                    : meals.isEmpty
                        ?  Center(// search found no results
                            child: Text(
                              'No recipes found for "$searchText".',
                              style: const TextStyle(fontSize: 18),
                            ),
                          )

                    : ListView.builder(
                        itemCount: meals.length, // one card per meal
                        itemBuilder: (context, index) {
                          final meal = meals[index];
                          return Padding(
                            padding: const EdgeInsets.only(
                              bottom: 15,
                            ), // space between cards
                            child: RecipeCard(
                              imageUrl: meal.imageUrl,
                              title: meal.title,
                              onTap: () {
                                // Navigate to the detail screen when a recipe card is tapped
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        DetailScreen(meal: meal),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
