# Student Management System

A database-driven web application developed using Python, Flask, MySQL, HTML, and CSS.

## Project Description

This project allows students to register their information and provides an admin dashboard to manage student records.

## Features

- Student registration
- View all registered students
- Add new students through the admin dashboard
- Edit student information
- Delete student records
- MySQL database integration

## Technologies Used

- Python
- Flask
- MySQL
- MySQL Connector/Python
- HTML
- CSS
- Jinja2

## Project Structure

```text
Student-Management-System-Flask/
├── app.py
├── README.md
├── students.sql
├── templates/
│   ├── home.html
│   └── admin.html
└── static/
    └── style.css
```

## Installation and Setup

1. Install Python.
2. Install Flask:

   `pip install flask`

3. Install MySQL Connector:

   `pip install mysql-connector-python`

4. Start your MySQL server.
5. Create a database named `flask_practice`.
6. Import the `students.sql` file using phpMyAdmin.
7. Run the application:

   `python app.py`

8. Open your browser:

   - Student Page: `http://127.0.0.1:5000/`
   - Admin Dashboard: `http://127.0.0.1:5000/admin`


9.## Screenshots

### Home Page
![Home](screenshots/homepage.jpg)

### Admin Page
![Admin](screenshots/admin-add.jpg)

### Edit Student
![Edit](screenshots/admin.edit.jpeg)

## Author

Computer Science Student
