
# Moto-Taxi App MVP Blueprint

## Overview

This document outlines the plan for building a Minimum Viable Product (MVP) for a moto-taxi application. The app will connect moto-taxi drivers and customers, allowing customers to request rides and drivers to accept them. The backend will be powered by Firebase.

## Features

### Implemented Features
- **Project initialization**
### Current Sprint: MVP Core Features

*   **User Authentication:**
    *   Separate sign-up and login for drivers and customers.
    *   Firebase Authentication will be used for user management.

*   **Map Integration:**
    *   Display a map showing the user's current location.
    *   Drivers will see their current location on the map.
    *   Customers will see their location and nearby drivers.

*   **Ride Request & Acceptance:**
    *   Customers can request a ride by setting their pickup and drop-off locations.
    *   Drivers receive ride requests and can accept or decline them.

*   **Real-time Location Tracking:**
    *   Once a ride is accepted, the customer can see the driver's real-time location.
    *   The driver can see the customer's pickup location.

### Future Enhancements

*   **Fare Calculation:** Automatically calculate the ride fare based on distance.
*   **Payment Integration:** Allow customers to pay for rides within the app.
*   **Rating and Review System:** Customers and drivers can rate and review each other.
*   **Ride History:** Users can view their past rides.

## Technical Plan

1.  **Firebase Setup:**
    *   Integrate `firebase_core`, `firebase_auth`, and `cloud_firestore`.
    *   Set up Firebase Authentication for email/password and Google Sign-In.
    *   Create Firestore collections for `users` (with roles for 'driver' and 'customer'), `rides`, and `driver_locations`.

2.  **UI Development:**
    *   Use Material Design components for a clean and intuitive user interface.
    *   Create separate screens for:
        *   Login/Sign-up
        *   Customer Home (Map with ride request form)
        *   Driver Home (Map with incoming ride requests)
        *   Ride in Progress (Map with real-time tracking)

3.  **Map & Location Services:**
    *   Use the `google_maps_flutter` package for map display.
    *   Use the `location` package to get the user's current location.
    *   Implement real-time location updates using Firestore streams.

4.  **State Management:**
    *   Use the `provider` package for simple state management, such as managing the user's authentication state and the current ride status.

## Firestore Data Model

*   **users (collection):**
    *   `uid` (document ID)
    *   `email`
    *   `role` ('driver' or 'customer')
    *   `name`
    *   `createdAt`

*   **rides (collection):**
    *   `rideId` (document ID)
    *   `customerId`
    *   `driverId` (nullable)
    *   `pickupLocation` (GeoPoint)
    *   `dropoffLocation` (GeoPoint)
    *   `status` ('pending', 'accepted', 'in_progress', 'completed', 'cancelled')
    *   `createdAt`
    *   `updatedAt`

*   **driver_locations (collection):**
    *   `driverId` (document ID)
    *   `location` (GeoPoint)
    *   `updatedAt`
