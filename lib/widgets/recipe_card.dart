import 'package:flutter/material.dart';
import '../utilities/constants.dart';

//Reusable Recipe Card Widget
class RecipeCard extends StatelessWidget {
  const RecipeCard({ //  // Named + required parameters.

    super.key,
    required this.imageUrl,
    required this.title,
    required this.onTap,});

  final String imageUrl;  // link to the picture on TheMealDB
  final String title;      // text shown under the picture
  final VoidCallback onTap; // function to run on tap (the screen decides what it does

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: kBackgroundColor,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 3), // changes position of shadow
            ),
          ],
      
        ),
               // Recipe Card Content, column to arrange the image and recipe information vertically
        child:Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Recipe Image
             ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(10),
              ),
              child: Image.network(
                imageUrl,
                height: 150,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}