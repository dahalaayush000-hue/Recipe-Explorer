import 'package:flutter/material.dart';
import '../utilities/constants.dart';

// Full screen shown when recipes can't be loaded.
// Shows an icon, a short message and a "Try again" button.
class ErrorView extends StatelessWidget {


  const ErrorView({
    super.key,
    required this.message,
    required this.onRetry,
  });

    final String message;
  
  final VoidCallback onRetry;// Runs when the user taps "Try again".

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // BODY
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: kBackgroundColor, 

        child: Padding(
          padding: const EdgeInsets.all(30),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, 

            children: [
              // ICON
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 236, 231, 232),
                  shape: BoxShape.circle, // round background behind the icon
                ),
                child: const Icon(
                  Icons.wifi_off_rounded,
                  size: 50,
                  color: Color.fromARGB(255, 39, 21, 21),
                ),
              ),

              const SizedBox(height: 25),

              // TITLE
              const Text(
                'Something went wrong',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: kTextColor,
                ),
              ),

              const SizedBox(height: 10),

              // MESSAGE
              Text(
                message, // comes from the constructor ; from main.dart for now
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  color: kSecondaryTextColor, 
                ),
              ),

              const SizedBox(height: 30),

             // TRY AGAIN BUTTON-----------------------------------------------
              TextButton(
                onPressed: onRetry, // runs the function passed in from the screen

                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                  decoration: BoxDecoration(
                    color: kPrimaryColor,
                    borderRadius: BorderRadius.circular(10), // same radius as the search bar
                  ),

                  child: const Row(
                    mainAxisSize: MainAxisSize.min, // Row only as wide as its children

                    children: [ 
                      Icon(
                        Icons.refresh,
                        color: Colors.white,
                      ),

                      SizedBox(width: 8),

                      Text(
                        'Try again',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}