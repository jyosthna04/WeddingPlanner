

# Wedding Planner Dashboard

This is a simple web-based system built to help wedding planners keep track of their bookings. You can easily add new events, view existing clients, update details, or cancel appointments.

## What it uses

* **Java & JSP:** The engine running behind the scenes to process the data.
* **Apache Tomcat 9:** The local web server that hosts the app.
* **MySQL:** The database where all the wedding info is securely saved.
* **HTML & CSS:** What creates the actual visual layout, colors, and design.

## What it can do

* **Add Bookings:** Fill out a quick form with the bride and groom's names, phone number, date, venue, and event type.
* **View the Schedule:** See everything in a clean table with color-coded tags for different events (like Sangeet or Reception).
* **Edit Details:** Click a button to fix mistakes or change dates/venues.
* **Delete Entries:** Remove individual bookings or clear the whole list at once.
* **Keep Data Safe:** Built safely to prevent malicious inputs from breaking your database.

## How to run it

1. Set up the database in your MySQL program.
2. Open `DBConnection.java` and type in your MySQL username and password.
3. Drop the MySQL connector file into your `WEB-INF/lib` folder so the code can talk to the database.
4. Run the project using **Tomcat 9**.
5. Open your web browser and go to your local address to see it live!

<img width="1763" height="970" alt="image" src="https://github.com/user-attachments/assets/8813e423-e582-4203-bdac-8173c20cb70e" />
