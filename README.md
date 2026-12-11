# RecipeHub

A Flutter recipe app that lets you browse recipes by category, search for meals, read full recipes, and save favorites on your device. Recipe data comes from [TheMealDB](https://www.themealdb.com/api.php).

## Student

- **Name:** Shrestha Arun
- **Student ID:** 2025591178
- **Course:** Mobile App Design (Flutter), Semester 2026-2, Final Project

## Flutter version

```
PASTE THE FIRST LINE OF `flutter --version` HERE
```

## Features

- Home screen with all meal categories in a grid
- Meal list for each category, with thumbnails
- Meal detail screen with image, category, area, ingredients with measures, and instructions
- Search by meal name, with a clear message when nothing is found
- Favorites saved on the device with `shared_preferences`, still there after restarting the app
- Bottom navigation bar with Home, Search, and Favorites
- Loading indicators and error messages with a Retry button on every screen that uses the API
- About screen with my name, student ID, and photo
- Custom app name (RecipeHub) and color theme

## Optional extensions implemented

- Random Meal button (dice icon on the Home screen)
- Pull-to-refresh on the Home and meal list screens

## How to run

1. Install the [Flutter SDK](https://docs.flutter.dev/get-started/install) and set up an Android or iOS emulator.
2. Clone this repository:
   ```
   git clone https://github.com/shresthaarun011-spec/mobile-app-final-2025591178.git
   cd mobile-app-final-2025591178
   ```
3. Install the packages:
   ```
   flutter pub get
   ```
4. Start an emulator, then run the app:
   ```
   flutter run
   ```

The emulator needs internet access, because the app loads recipes from TheMealDB.

## Screenshots

| Home | Meal detail | Favorites |
|---|---|---|
| ![Home](screenshots/home.png) | ![Detail](screenshots/detail.png) | ![Favorites](screenshots/favorites.png) |

| Search | About |
|---|---|
| ![Search](screenshots/search.png) | ![About](screenshots/about.png) |

## Project structure

```
lib/
  main.dart                  App theme and bottom navigation
  models/                    Category and Meal classes with fromJson
  services/
    meal_api.dart            All TheMealDB API calls
    favorites_storage.dart   Saving favorites with shared_preferences
  screens/                   Home, meal list, meal detail, search, favorites, about
  widgets/
    meal_card.dart           Reusable meal row
```

## Credits

Recipe data and images from [TheMealDB](https://www.themealdb.com/).