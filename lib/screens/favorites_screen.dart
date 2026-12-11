import 'package:flutter/material.dart';

import '../utilities/constants.dart';
import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../widgets/recipe_card.dart';
import 'detail_screen.dart';

// Favourites page: category grid comes in the next step
class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
    // DATA FOR THE SCREEN
  List<Meal> favorites = []; // saved meals, empty until loaded
  bool isLoading = true; // true while reading from the device

  @override
  void initState() {
    super.initState(); // always first
    loadFavorites(); //read the saved meals when the tab opens
  }

  //----------- LOAD SAVED MEALS FROM THE DEVICE
  Future<void> loadFavorites() async {
    final result = await FavoritesStorage().loadFavorites(); // no internet needed, so no try/catch

    setState(() {
      favorites = result;
      isLoading = false;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        foregroundColor: kTextColor,
        title: const Text(
          'Savour',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        elevation: 0,
      ),
      body: Container(
        color: kBackgroundColor,
         padding: const EdgeInsets.all(20),

        child: isLoading
            ? const Center(child: CircularProgressIndicator()) // spinner while reading
            : favorites.isEmpty
                ? const Center( // nothing saved yet
                    child: Text(
                      'No favourites yet!',
                      style: TextStyle(fontSize: 18, color: kSecondaryTextColor),
                    ),
                  )
                //--------------------FAVORITES LIST--------------------
                : ListView.builder(
                    itemCount: favorites.length, // one card for each saved meal
                    itemBuilder: (context, index) {
                      final meal = favorites[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 15), // space between cards
                        child: RecipeCard(
                          imageUrl: meal.imageUrl,
                          title: meal.title,
                          onTap: () async {
                            //await = wait until the user comes back from the detail screen
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailScreen(meal: meal),
                              ),
                            );
                            loadFavorites(); // reload, because the heart may have been removed
                          },
                        ),
                      );
                    },
                  ),
      ),
    
    );
  }
}