# Gujarat Tourist Guide

A Flutter application that serves as a digital companion for tourists visiting Gujarat.

## Features

### User Registration & Authentication
- User registration with username, email, and password
- Secure login system
- Local database storage using SQLite

### Tourist Places
- Curated list of Gujarat's top tourist destinations:
  - Statue of Unity (Kevadia)
  - Somnath Temple (Somnath)
  - Gir National Park (Gir)
  - Rann of Kutch (Kutch)
  - Dwarka (Dwarka)
- Detailed descriptions and pricing information
- Location details for each destination

### Ticket Booking System
- Book tickets for tourist attractions
- Generate unique ticket numbers
- Select visit dates
- View booking history
- Price display (including free entry locations)

### Simple UI/UX Design
- Clean and intuitive interface
- Orange color theme representing Gujarat's vibrant culture
- Card-based layout for easy navigation
- Responsive design elements

## Technical Implementation

### Database
- SQLite database using `sqflite` package
- Three main tables: users, tourist_places, tickets
- Proper foreign key relationships
- Pre-populated with sample tourist destinations

### Architecture
- Model-View separation
- Service layer for database operations
- Screen-based navigation

### Dependencies
- `sqflite`: Local database functionality
- `path`: Database path management
- `cupertino_icons`: iOS-style icons

## Getting Started

1. Clone the repository
2. Run `flutter pub get` to install dependencies
3. Run `flutter run` to start the application

## Usage

1. **Registration**: Create a new account with username, email, and password
2. **Login**: Sign in with your credentials
3. **Browse Places**: View the list of tourist destinations
4. **Book Tickets**: Select a place and book tickets for your visit
5. **View Tickets**: Check your booking history in the My Tickets section

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   ├── user.dart
│   ├── tourist_place.dart
│   └── ticket.dart
├── services/                 # Database services
│   └── database_service.dart
└── screens/                  # UI screens
    ├── login_screen.dart
    ├── register_screen.dart
    ├── home_screen.dart
    ├── places_screen.dart
    ├── book_ticket_screen.dart
    └── ticket_screen.dart
```
