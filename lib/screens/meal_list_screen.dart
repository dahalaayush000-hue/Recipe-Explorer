import 'package:flutter/material.dart';

import '../models/category.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../services/meal_exception.dart';
import '../utilities/constants.dart';
import '../widgets/error_view.dart';
import '../widgets/recipe_card.dart';
import 'detail_screen.dart';

// MEAL LIST PAGE
//It shows all meals of the category that was tapped on Home.
class MealListScreen extends StatefulWidget {
  const MealListScreen({super.key, required this.category});

  final Category category; // the category tapped on Home, example: Beef

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

// MEAL LIST PAGE STATE
class _MealListScreenState extends State<MealListScreen> {
  // DATA FOR THE SCREEN
  List<Meal> meals = []; // meals of this category, empty until the API answers
  bool isLoading = true; // true at start because loading begins right away
  String? errorMessage; // null means no error

  @override
  void initState() {
    super.initState(); // always first
    loadMeals(); //start loading the meals when the screen opens
  }

  //----------- LOAD MEALS OF THIS CATEGORY FROM THE API
  Future<void> loadMeals() async {
    setState(() {
      isLoading = true; // show the spinner
      errorMessage = null; // remove old error so Try again starts clean
    });

    try {
      final result = await MealApi().fetchMealsByCategory(widget.category.name); // widget. = data from the constructor

      setState(() {
        meals = result;
        isLoading = false;
      });
    } on MealException catch (e) {
      //if the request fails, show the friendly message from MealApi
      setState(() {
        errorMessage = e.message;
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    //if there is an error, show the full error screen instead of the list
    if (errorMessage != null) {
      return ErrorView(message: errorMessage!, onRetry: loadMeals);
    }

    return Scaffold(
      // APP BAR
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        foregroundColor: kTextColor,
        title: Text(widget.category.name), // example: Beef
        elevation: 0,
      ),

      // BODY
      body: Container(
        color: kBackgroundColor,
        padding: const EdgeInsets.all(20),

        child: isLoading
            ? const Center(child: CircularProgressIndicator()) // spinner while loading
            //--------------------MEAL LIST--------------------
            : ListView.builder(
                itemCount: meals.length, // one card for each meal
                itemBuilder: (context, index) {
                  final meal = meals[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 15), // space between cards
                    child: RecipeCard( // same card as the Search screen
                      imageUrl: meal.imageUrl,
                      title: meal.title,
                      onTap: () {
                        // open the detail screen of the tapped meal
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailScreen(meal: meal),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
      ),
    );
  }
}