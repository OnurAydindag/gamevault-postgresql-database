# GameVault Database Project

This project is a PostgreSQL database design for a digital game distribution platform similar to Steam or Epic Games.

The database stores the following information:

* Game developer companies
* Games
* Game genres
* Relationships between games and genres (many-to-many)

---

## Database Structure

The database consists of the following tables:

* **developers**: Stores game developer companies
* **games**: Stores game information and links each game to a developer
* **genres**: Stores game genres
* **games_genres**: Junction table for the many-to-many relationship between games and genres

Primary Key (PK) and Foreign Key (FK) constraints are used to ensure data integrity.

---

## Features

* One-to-Many relationship between developers and games
* Many-to-Many relationship between games and genres
* Sample data insertion
* Update and delete operations
* Reporting queries using JOIN, WHERE, ORDER BY, and LIKE

---

## ER Diagram

The ER diagram of the database is shown below:

The diagram was created using pgAdmin / dbdiagram.io.

---

## Technologies Used

* PostgreSQL
* pgAdmin
* SQL

---

## Note

This project was created as a database design assignment.
