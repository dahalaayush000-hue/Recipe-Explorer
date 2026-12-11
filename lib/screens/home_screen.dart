import 'package:flutter/material.dart';

import '../models/category.dart';
import '../services/meal_api.dart';
import '../services/meal_exception.dart';
import '../utilities/constants.dart';
import '../widgets/error_view.dart';
import 'meal_list_screen.dart';
import 'about_screen.dart';

//It shows all meal categories from the API in a grid.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

// HOME PAGE STATE
class _HomeScreenState extends State<HomeScreen> {
  // DATA FOR THE SCREEN
  List<Category> categories =
      []; // list of categories, empty until the API answers
  bool isLoading =
      true; // true at start because loading begins as soon as the screen opens
  String? errorMessage; // null means no error, otherwise it holds the message for ErrorView

  @override
  void initState() {
    super.initState(); // always first
    loadCategories(); //start loading categories when the screen opens
  }

  //----------- LOAD CATEGORIES FROM THE API
  Future<void> loadCategories() async {
    setState(() {
      isLoading = true; // show the spinner
      errorMessage = null; // remove old error so Try again starts clean
    });

    try {
      final result = await MealApi()
          .fetchCategories(); // wait for the API to send the categories

      setState(() {
        categories = result;
        isLoading = false;
      });
    } on MealException catch (e) {
      //if the request fails, MealApi throws MealException with a friendly message
      setState(() {
        errorMessage = e.message;
        isLoading = false;
      });
    }
  }

  Widget build(BuildContext context) {
    //if there is an error, show the full error screen instead of the grid
    if (errorMessage != null) {
      return ErrorView(message: errorMessage!, onRetry: loadCategories); // Try again = load categories again
    }
    return Scaffold(
      appBar: AppBar(
        
        
        title: const Text(
          'Savour',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          
        ),
        actions: [
          // INFO BUTTON: opens the About page
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AboutScreen()),
              );
            },
          ),
        ],
        elevation: 0,
      ),
      body: Container(
        color: kBackgroundColor,
        padding: const EdgeInsets.all(20),
        child: isLoading
            ? const Center(
                child: CircularProgressIndicator(),
              ) // spinner while loading
            //--------------------CATEGORY GRID--------------------
            : GridView.builder(
                //New concept: GridView.builder works like ListView.builder but puts items in a grid
                itemCount: categories.length, // one card for each category
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // number of categories in one row, example: 3 makes 3 columns
                  crossAxisSpacing: 15, // space between columns
                  mainAxisSpacing: 15, // space between rows
                ),
                itemBuilder: (context, index) {
                  final category =
                      categories[index]; // the category for this card

                  // CATEGORY CARD
                  return GestureDetector(
                    onTap: () {

                      // open the meal list of the tapped category
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MealListScreen(category: category),
                        ),
                      );
                    }, // will open the meal list screen in the next step
                    child: Container(
                      decoration: BoxDecoration(
                        color: kCardColor,
                        borderRadius: BorderRadius.circular(
                          10,
                        ), // same round corners as the recipe card
                      ),
                      child: Column(
                        children: [
                          // Category Image
                          Expanded(
                            //Expanded gives the image all the space left after the name
                            child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: Image.network(
                                category.imageUrl,
                              ), // picture from TheMealDB
                            ),
                          ),

                          // Category Name
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Text(
                              category.name, // example: Beef, Chicken, Dessert
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: kTextColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
