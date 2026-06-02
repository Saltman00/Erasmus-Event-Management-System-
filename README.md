Here is a detailed and professional `README.md` in English, completely based on the actual content of your project report and SQL script. I have removed any mention of R or unrelated technologies, focusing strictly on your MySQL database implementation for the Erasmus Event Management System.

---

# Erasmus Event Management System 🌍🎓

**University of Minho** | BSc in Computer Science (Licenciatura em Ciências da Computação)

**Course:** Database Systems (Unidade Curricular de Bases de Dados) - 2025/2026

## 📖 About the Project

The **Erasmus Event Management System** is a robust relational database designed for student associations (such as the Erasmus Student Network - ESN) to streamline the organization of activities and the integration of international students.

Currently, many student organizations rely on fragmented spreadsheets, leading to lost payments, overbooked trips, and communication breakdowns. This database solves these issues by centralizing student profiles, event logistics, waitlists, optional payments, and feedback collection into a single, optimized platform.

## ⚙️ Key Features & Advanced SQL Implementation

The database goes beyond simple tables, incorporating advanced relational database features to ensure data integrity and automate operations:

* **Strict Capacity Control (Triggers):** A `BEFORE INSERT` trigger (`Before_Registration_Insert`) automatically aborts registrations if an event's maximum capacity has been reached, preventing overbooking.
* **Automated Calculations (Functions):** A custom function (`Get_Available_Spots`) calculates the exact number of remaining spots for any given event in real-time.
* **Financial Automation (Stored Procedures):** The `Complete_Payment` procedure abstracts and secures the process of updating a student's payment status to 'Completed'.
* **Data Abstraction (Views):** Custom SQL Views are implemented for different roles, including:
* `V_EventAttendance`: For Event Coordinators to track participant lists.
* `V_BuddyNetwork`: For HR to monitor the assignment between Local Buddies and Erasmus Students.
* `V_FinancialControl`: For the Treasurer to easily track 'Pending' payments.


* **Query Optimization (Indexes):** Strategic indexing (`idx_student_country`, `idx_event_date`, `idx_payment`) to drastically speed up search operations and demographic analyses.
* **Role-Based Access Control:** Pre-configured MySQL users (`coordinator` and `student`) with specific privileges to ensure data security.

## 🗄️ Database Schema Overview

The database is fully normalized up to the **Third Normal Form (3NF)** and consists of the following core entities:

* `Erasmus_Student`: Tracks international students and their dietary restrictions.
* `Local_Student`: Tracks local "Buddies" who assist incoming students.
* `Organizer`: Tracks staff hierarchy (includes recursive supervision relations).
* `Event`: Manages social, cultural, and travel activities with strict capacities.
* `Feedback`: Stores student ratings and comments for attended events.
* *Associative & Multivalued Tables:* `Registers`, `Manages`, `Student_Phone`, `Organizer_Phone`.

## 🛠️ Technologies Used

* **Database Management System:** MySQL 8.0
* **Conceptual Modeling:** brModelo (Entity-Relationship/Chen Notation)
* **Logical Modeling & Implementation:** MySQL Workbench

## 📁 Repository Structure

* `database_project_1.sql`: The complete SQL script containing the schema creation, table definitions, foreign key constraints, user creation, data population (mock data), views, indexes, functions, procedures, and triggers.
* `BD-LCC-2526-CeylinAkgul_ArdaHepguler.docx`: The comprehensive project report detailing requirement analysis, ER diagrams, logical models, normalization, and relational algebra queries.

## 🚀 How to Run the Project

To set up and test the database on your local machine:

1. Ensure you have **MySQL Server** and **MySQL Workbench** (or any compatible SQL client) installed.
2. Open your SQL client and connect to your local server.
3. Load the `database_project_1.sql` file.
4. Execute the script. It will automatically:
* Create the `databaseproject` schema.
* Build all tables and relationships.
* Insert sample data (students, organizers, events, registrations).
* Generate the views, indexes, procedures, and triggers.


5. At the bottom of the script, you will find *Translation of User Queries into SQL (Testing)*. You can run these `SELECT` statements to test the database functionality (e.g., finding the top 3 Erasmus origin countries, tracking pending payments, etc.).

## 👥 Authors

* **Ceylin Akgül** (e12924)
* **Arda Hepgüler** (e12926)

---

*Developed as part of the Database Systems curriculum at Universidade do Minho.*
