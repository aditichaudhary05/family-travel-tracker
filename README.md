# 👨‍👩‍👧‍👦 Family Travel Tracker

A full-stack web application that allows families to track the countries they have visited. Each family member has their own travel history, and visited countries are displayed on an interactive world map using a unique color for each member.

## Features

* Add multiple family members
* Track visited countries separately for each member
* Interactive world map visualization
* Unique color assigned to each family member
* Countries are highlighted automatically
* Data stored permanently using PostgreSQL
* Server-side rendering with EJS
* Simple and intuitive user interface

## Tech Stack

### Frontend

* EJS
* HTML
* CSS
* JavaScript

### Backend

* Node.js
* Express.js

### Database

* PostgreSQL

## Preview

![Family Travel Tracker](./screenshots/screenshot.png)

## Project Structure

```text
family-travel-tracker/
│
├── public/
│   ├── styles/
│   │   └── main.css
│   │   └── new.css
│
├── views/
│   └── index.ejs
│   └── new.ejs
│
├── screenshots/
│   └── screenshot.png
│
├── index.js
├── countries.csv
├── package.json
├── package-lock.json
├── queries.sql
└── README.md
```

## Installation

### 1. Clone the repository

```bash
git clone https://github.com/your-username/family-travel-tracker.git
```

### 2. Navigate to the project folder

```bash
cd family-travel-tracker
```

### 3. Install dependencies

```bash
npm install
```

### 4. Set up PostgreSQL and create the required database

Run the SQL queries provided in `queries.sql`.

### 5. Configure the database connection

Update the PostgreSQL connection details in `index.js`.

### 6. Start the server

```bash
nodemon index.js
```

### 7. Open your browser

```text
http://localhost:3000
```

## Database Schema

### users

| Column | Type               |
| ------ | ------------------ |
| id     | SERIAL PRIMARY KEY |
| name   | VARCHAR            |
| color  | VARCHAR            |

### countries

| Column       | Type               |
| ------------ | ------------------ |
| id           | SERIAL PRIMARY KEY |
| country_code | VARCHAR UNIQUE     |
| country_name | VARCHAR            |

### visited_countries

| Column       | Type               |
| ------------ | ------------------ |
| id           | SERIAL PRIMARY KEY |
| country_code | VARCHAR            |
| user_id      | INTEGER            |

### Relationships

* Each user can have many visited countries.
* `visited_countries.user_id` references `users.id`.
* `visited_countries.country_code` references `countries.country_code`.

## What I Learned

This project helped me practice:

* Express.js routing
* PostgreSQL table relationships
* Foreign keys and relational database design
* SQL joins and queries
* EJS templating
* Handling form submissions
* Dynamic rendering of user-specific data
* Full-stack application development with Node.js and Express

## Future Improvements

* User authentication
* Edit and delete family members
* Travel statistics dashboard
* Country search and filtering
* Travel wishlist feature
* Family travel comparison view

## Author

Aditi Chaudhary

---

This project was built as part of my journey learning full-stack web development with Node.js, Express, PostgreSQL, and EJS.
