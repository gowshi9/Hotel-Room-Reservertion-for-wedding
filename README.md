# Hotel Room Reservation System (Wedding-Focused)

A comprehensive web-based hotel room reservation management system specifically tailored for wedding events. Built using Spring Boot, MySQL, and secured with JWT, this system streamlines room allocation, automates booking workflows, and manages real-time room availability for wedding guests.

---

## 🛠️ Features

* **Wedding Booking Workflow:** End-to-end reservation funnel designed to handle large-scale room blocking and allocations for wedding events.
* **Real-time Availability Management:** Dynamic tracking of room statuses to optimize occupancy and prevent booking conflicts.
* **Secure Authentication:** Robust user login and role-based access control implemented using JSON Web Tokens (JWT).
* **Scalable Database Design:** Efficient relational data mapping with MySQL for handling guest details, room types, and transaction logs.

---

## 💻 Technology Stack

* **Backend Framework:** Spring Boot 3.x
* **Security Framework:** Spring Security (JWT Authentication)
* **Database:** MySQL
* **API Architecture:** RESTful APIs
* **Build Tool:** Maven

---

## ⚙️ Prerequisites

* JDK 17 or higher
* MySQL Server (Running locally or hosted)
* Apache Maven

---

## 🗄️ Database Setup

1. Open your MySQL terminal or Workbench and create the database:
```sql
   CREATE DATABASE hotel_wedding_db;
