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

* **Home Screen:**
    * Displays a curated feed of car news summaries.
    * Includes a search bar for car lookups.
    * Features a navigation bar with icons for "News," "Lookup," and "Events."
    
    ![Home Screen Wireframe](screens/Home%20Screen.png)
    ![Home Screen Side Menu Wireframe](screens/Home%20Screen%20Side%20Menu.png)
* **Car Lookup Screens:**
    * **Search Screen:**
        * Shows a search bar for car models.
        * Offers suggestions as the user types.
        * Provides a clear "Search" button.

        ![Car Lookup Search Screen](screens/Search%20Screen.png)

    * **Results Screen:**
        * Displays detailed specifications in a clear and concise format.
        * Provides price comparisons from multiple sources.
        * Provides links to external sites for purchase.
        * Shows relevant images of the car model.

        ![Car Lookup Results Screen](screens/Search%20Result%20Example.png)
        
    * **Event Map Screen:**
        * Displays a map with markers for nearby car events.
        * Shows event details in a pop-up window when a marker is tapped.
        * Includes a "save to calendar" button.
        * ![Event Map Screen](screens/Car%20Events.png)

    * **News Article Screen:**
        * Displays the full news article.
         Displays the source.
        * Allows for article sharing.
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