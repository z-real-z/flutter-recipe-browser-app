# Foody - Recipe Browser App

## Student Information

Name: zeyid abdulkdir
Student ID: ATE/2566/16

## Track

Track C — Recipe Browser App

## Description

Foody is a Flutter mobile application that uses TheMealDB REST API to browse meal categories, explore recipes, and view detailed cooking instructions with ingredients and YouTube tutorial links.

## Features

* Browse meal categories
* View meals by category
* View detailed recipe instructions
* View ingredients and measurements
* Open YouTube cooking tutorials
* Loading and error handling states
* REST API integration using http package
* FutureBuilder implementation

## Technologies Used

* Flutter
* Dart
* HTTP package
* FutureBuilder
* Cached Network Images

## API Endpoints Used

* GET /categories.php
* GET /filter.php?c={category}
* GET /lookup.php?i={mealId}

API Base URL:
https://www.themealdb.com/api/json/v1/1

## Project Structure

lib/

* models/
* services/
* screens/
* core/

## How To Run

1. Clone the repository
2. Run flutter pub get
3. Run flutter run

## Known Limitations

* Some animations were simplified for performance optimization
* Internet connection is required for API data loading

## GitHub Repository

https://github.com/z-real-z/flutter-recipe-browser-app
