# Car Culture - App Design Proposal

**Tagline:** Everything Cars, All in One Place.

**Implementation Scope:**

Car Culture is a comprehensive mobile application designed to immerse users in the vibrant world of automotive enthusiasm. It serves as a central hub for car enthusiasts, providing up-to-date news, detailed vehicle information, and a dynamic event finder. **To personalize the user experience, Car Culture offers a robust login system, allowing users to create accounts and save their favorite content.** By aggregating news from trusted sources, Car Culture keeps users informed about the latest industry trends, offering valuable buying advice and insights into the evolving landscape of petrol and electric vehicles. The app's car lookup feature empowers users to explore detailed specifications, compare prices from various platforms, and seamlessly navigate to purchase options. **With a user account, users can save their favorite car searches for quick access.** Furthermore, the integrated map function allows users to discover and attend local car events, fostering a sense of community and shared passion. **Users can save events to their personal calendars and see which events are gaining popularity among other Car Culture users.** **Additionally, users can save favorite articles to read later.** Car Culture aims to be the go-to app for anyone with a love for cars, delivering a seamless and engaging experience. **By providing a platform for users to create personalized collections of saved content, Car Culture enhances user engagement and fosters a deeper connection with the automotive community.**

## Main Features

* **News Aggregation:**
    * Consolidates news from reputable automotive sources.
    * Provides summaries of key articles, focusing on buying advice and market trends.
    * Offers insights into the petrol vs. electric vehicle debate.
* **Car Lookup:**
    * Enables users to search for specific car models.
    * Displays detailed specifications, including 0-100 km/h times, fuel economy, engine information, and top speeds.
    * Compares prices from various online platforms (e.g., Carsales).
    * Directs users to external websites for purchase options.
* **Event Finder:**
    * Utilizes a map-based interface to locate nearby car events.
    * Provides event details, including location, estimated attendance, and event descriptions.
    * Offers a "save to calendar" feature for easy event management.

## User Profiles and Analysis

**User Personas:**

* **Persona 1: Alex, the Aspiring Enthusiast (Age 22)**
    * Alex is a university student with a budding interest in cars. He's passionate about learning more about different models and attending local events.
    * **Needs:** Access to reliable information, easy-to-understand specifications, and a way to connect with the car community.
    * **Goals:** Find affordable cars, attend car meets, and learn about car maintenance.
    * **Tech Savviness:** High

    **Tech Savviness Visualization:**

    ```
    High: ■■■■■
    Medium:
    Low:
    ```

    **Car Event Attendance Interest:**

    ```
    Very High: ■■■■■
    High:
    Medium:
    Low:
    ```

* **Persona 2: Sarah, the Informed Buyer (Age 35)**
    * Sarah is a professional looking to upgrade her vehicle. She values detailed information and price comparisons.
    * **Needs:** Accurate specifications, price comparisons, and buying advice.
    * **Goals:** Find the best car for her needs and budget.
    * **Tech Savviness:** Medium

    **Tech Savviness Visualization:**

    ```
    High:
    Medium: ■■■
    Low:
    ```

    **Price Comparison Importance:**

    ```
    Very High: ■■■■
    High:
    Medium:
    Low:
    ```

* **Persona 3: Max, the Community Driver (Age 28)**
    * Max is a car enthusiast that lives for the car community. He is always looking for the next meet.
    * **Needs:** Easy-to-use event finder and event details.
    * **Goals:** Attend as many events as possible.
    * **Tech Savviness:** Medium

    **Tech Savviness Visualization:**

    ```
    High:
    Medium: ■■■
    Low:
    ```

    **Event Attendance Frequency:**

    ```
    Very High: ■■■■■
    High:
    Medium:
    Low:
    ```
**User Usage and Competitive Advantage:**

Users will find Car Culture appealing due to its intuitive and minimalistic design, tailored to resonate with a younger, tech-savvy audience. The app's clean interface and streamlined functionality will provide a seamless user experience. Unlike competitors that may focus on a single aspect (e.g., news or car sales), Car Culture integrates multiple essential features into one convenient platform. The event finder, in particular, will foster a sense of community and provide a unique value proposition.

## Wireframes/Mockups (Figma - Descriptions)

### 🚗 **Figma Prototype Link** 🚗  

🔗 **[View Car Culture Figma Prototype](https://www.figma.com/proto/CBC4CvpDvPTKoztg77dg2c/Assignent-1---Wireframe?node-id=2-2&t=M7YoWu7Di3P5Mwt3-1&scaling=scale-down&content-scaling=fixed&page-id=0%3A1)** 🔗  

* **Login Screen:**
    * Includes fields for username or email address and password.
    * Features a prominent "Login" button.
    * Provides easily accessible options for "Forgot Password?" and "Sign Up."
    * Offers a "Remember Me" checkbox for user convenience.
    * Presents alternative login methods using Google or Apple accounts.

    ![Login Screen Wireframe](screens/Login.png)

* **Favorites Screen:**
    * Displays favorited cars with image, make/model, and a "remove" option. Shows "No favorite cars yet" if empty.
    * Lists saved news articles with title, source, and "remove" option. Shows "No favorite articles saved" if empty.
    * Shows favorited events with name, date/time, location, and "remove" option. Shows "No favorite events yet" if empty.
    * Features user's dream cars with image and make/model. Includes options to add/remove dream cars. Prompts "Tell us about your dream cars!" if empty.

    ![Favorites Screen Wireframe](screens/Favourites.png)

* **Home Screen:**
   * **Home Screen:**
    * The top section of the Home Screen displays summaries of the latest car news articles, potentially including headlines, brief descriptions, and images, with a way to read more.
    * The middle of the Home Screen features a prominent search bar for users to look up car models, possibly with placeholder text like "Search for cars..." and suggestions.
    * The bottom section of the Home Screen shows a brief overview of upcoming or nearby car events, potentially displaying event names, dates, and locations, with a link to view more details.
    * A side navigation bar is present on the Home Screen, offering a "Login" button for logged-out users and a "Favorites" option (along with other potential navigation items) once the user is logged in.
    
    ![Home Screen Wireframe](screens/Home%20Screen.png)
    ![Home Screen Side Menu Wireframe](screens/Home%20Screen%20Side%20Menu.png)
* **Car Lookup Screens:**
    * **Search Screen:**
    * Features a prominent search bar for users to enter car models.
    * Includes filtering options allowing users to refine their search based on:
        * Year
        * Model
        * Colour
        * Performance characteristics
        * Powertrain type (Petrol, Electric, Hybrid)

    * Offers dynamic search suggestions as the user types. These suggestions will display basic details directly within the search screen, such as:
        * Colour options available for the suggested model
        * 0-100 km/h (or 0-60 mph) acceleration time
        * Year of manufacture
        * Model name

    * Provides a clear and easily tappable "Search" button to initiate the car search based on the entered text and selected filters.

        ![Car Lookup Search Screen](screens/Search%20Screen.png)

    * **Results Screen:**
  * Presents detailed specifications of the selected car model in a clear and easily understandable format.
    * Offers price comparisons aggregated from multiple sources, allowing users to see different pricing options at a glance.
    * Provides direct links to external websites where the car can be purchased, facilitating a seamless transition for potential buyers.
    * Displays relevant images of the car model, showcasing various angles and features.
    * May include different colour options available for the model, allowing users to visualize the car in their preferred colour.
    * Could potentially feature an interactive 3D view of the car model, providing a more immersive and detailed visual experience.


        ![Car Lookup Results Screen](screens/Search%20Result%20Example.png)
        
* **Event Map Screen:**
    * Displays an interactive map interface populated with markers indicating the locations of nearby car events.
    * When a user taps on an event marker, a pop-up window appears displaying detailed information about that specific event.
    * Each event pop-up includes a "Save to Calendar" button, allowing users to easily add the event to their personal calendar.
    * Offers users the option to actively search for events within a specified radius or location.
    * Each event marker or pop-up will display a relevant cover image for the event, providing a visual preview.
    * If the user is logged into the app, they will have the functionality to create new car event listings. These user-submitted events will undergo an approval process before being publicly displayed on the map.
        * ![Event Map Screen](screens/Car%20Events.png)

    * **News Article Screen:**
    * Presents the complete content of the selected news article for the user to read.

    * Clearly displays the source or publication from which the article originated.

    * Allows registered users to contribute their own car-related articles, including the ability to add pictures. These user-submitted articles will go through an approval process before being published and visible to other users.

    * Provides functionality for users to share the article with others, including options to share via other platforms or directly with other users within the app.
        * ![Car News](screens/Car%20News.png)


## MVP Implementation Scope

**MVP (Minimum Viable Product):**

* **News Aggregation:** Implement the news aggregation feature, focusing on displaying summaries and links to original articles from a curated list of trusted sources.
* **Car Lookup (Limited):** Develop the car lookup functionality, allowing users to compare specifications and basic price information for **two pre-selected car options**. Prioritize essential specifications (e.g., engine, performance, fuel economy).
* **Event Map (Simplified):** Create a map-based event finder that displays nearby car events with basic details (e.g., event name, location, date).
* **User Authentication:** Implement user authentication using Firebase to enable account creation and login.

## Features to Exclude (for Initial MVP):

* **Advanced Price Comparison:** Exclude advanced price comparison features, such as filtering, sorting, or detailed price trend analysis.
* **Dynamic Car Database:** Instead of integrating with an external car database, **use hardcoded car data objects** for the two pre-selected cars. This will simplify initial development and allow for data visualization testing.
* **Detailed User Profiles and Social Features:** Exclude features such as detailed user profiles, friend lists, or social sharing capabilities.
* **In-App Purchases or Advertising:** Exclude any in-app purchase options or third-party advertising.
* **User-Generated Events:** Exclude the ability for users to create or add their own car events.

## Next Steps

1.  **Figma Wireframes:** Create the visual mockups based on the descriptions provided.
2.  **Markdown Formatting:** Ensure the document is well-formatted in Markdown within your GitHub repository.
3.  **Refinement:** Review and refine the document for clarity and completeness.

[def]: screens/homescreen.png