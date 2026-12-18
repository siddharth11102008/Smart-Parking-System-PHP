# 🚗 Smart Parking Management System

A web-based Smart Parking Management System developed using **PHP and MySQL** to manage society parking efficiently. The system provides separate Admin and Security panels to manage residents, vehicles, parking slots, guest entries, and parking reports.

## 📌 Project Overview

The Smart Parking Management System helps residential societies manage their parking facilities digitally. It allows administrators to manage society information and security staff to monitor vehicle entry and exit activities.

## ✨ Features

### 🔐 Admin Panel
- Admin login and authentication
- Dashboard for parking management
- Add, edit, view, and delete residents
- Manage vehicles
- Manage wings and units
- Add and manage security staff
- Manage parking slots
- Assign parking slots
- View resident and guest parking records
- Generate daily, guest, resident, and fine reports
- Search parking records
- Manage admin profile and password

### 🚓 Security Panel
- Security staff login
- Security dashboard
- Record resident vehicle entry
- Record guest vehicle entry and exit
- View parking slot availability
- View resident and guest parking logs
- Search guest records
- Generate today's parking report
- View overstay reports
- Manage security profile and password

### 🔑 Common Features
- Single login page for Admin and Security
- Role-based dashboard redirection
- MySQL database integration
- User-friendly interface

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| PHP | Backend development |
| MySQL | Database management |
| HTML | Webpage structure |
| CSS | Styling and design |
| XAMPP | Local development server |
| phpMyAdmin | Database management |
| Git & GitHub | Version control |

## 📂 Project Structure

```text
Smart-Parking-System-PHP/
│
├── admin/
│   ├── admin-dashboard.php
│   ├── admin-login.php
│   ├── resident management files
│   ├── vehicle management files
│   ├── parking slot management files
│   └── report files
│
├── security/
│   ├── security-dashboard.php
│   ├── security-login.php
│   ├── guest-entry.php
│   ├── guest-exit.php
│   ├── resident-entry.php
│   └── parking monitoring files
│
├── index.php
├── login.php
├── parking_db.sql
├── .gitignore
├── LICENSE
└── README.md
```

## ⚙️ Installation and Setup

### 1. Install XAMPP

Download and install XAMPP.

Start:
- Apache
- MySQL

### 2. Clone the Repository

Open CMD or VS Code Terminal:

```bash
git clone https://github.com/siddharth11102008/Smart-Parking-System-PHP.git
```

### 3. Move Project to htdocs

Place the project folder inside:

```text
C:\xampp\htdocs\
```

### 4. Create Database

1. Open `http://localhost/phpmyadmin/`.
2. Create a database named `parking_db`.
3. Select the database.
4. Click the Import tab.
5. Select `parking_db.sql`.
6. Click Import.

### 5. Configure Database Connection

Check the database connection settings in your PHP files.

Default local XAMPP connection:

```php
$conn = mysqli_connect("localhost", "root", "", "parking_db");
```

Update the connection details if your MySQL username, password, or database name is different.

### 6. Run the Project

Open your browser:

```text
http://localhost/Smart-Parking-System-PHP/
```

## 🔒 Security Note

- Use demo data when testing.
- Do not upload real resident information or private credentials.
- For production deployment, use password hashing and secure session handling.
- Configure database credentials securely.

## 👨‍💻 Developers

**Developed by:**
- Siddharth Solanki
- Devvrat

## 📜 License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

---

⭐ If you find this project useful, consider giving it a star on GitHub!
