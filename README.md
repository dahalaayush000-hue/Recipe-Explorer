# Savour

A recipe app made with Flutter for the Mobile App Design final project.
You can browse meals by category, search for meals, read the full recipe, and save favorites on your phone.
All recipe data comes from TheMealDB API.

**Name:** Aayush Dahal
**Student ID:** 2024991017

## Flutter version

Flutter 3.47.7  • channel stable • 
https://github.com/flutter/flutter.git

## Features

- Home screen with all meal categories in a grid
- Meal list screen for each category
- Detail screen with image, category, area, ingredients and instructions
- Search screen with a message when nothing is found
- Favorites with a heart button, saved with shared_preferences (they stay after closing the app)
- Bottom navigation bar with Home, Search and Favorites
- Loading spinner, and an error screen with a Try again button when there is no internet
- About screen with my name, student ID and photo

## How to run

1. Clone the repository
2. Open the project folder in VS Code
3. Run `flutter pub get`
4. Start an Android or iOS emulator
5. Run `flutter run`

## Screenshots

| Home | Search | Detail |
|------|--------|--------|
| ![Home](screenshots/home.png) | ![Search](screenshots/search.png) | ![Detail](screenshots/detail.png) |

| Favorites | About | No internet |
|-----------|-------|-------------|
| ![Favorites](screenshots/favorites.png) | ![About](screenshots/about.png) | ![Error](screenshots/error.png) |




## Optional extensions

None