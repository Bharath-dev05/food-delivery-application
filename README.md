<div align="center">

# 🍔 Fresh Fare

### Multi-Role Food Delivery Management System

*A full-stack food ordering platform inspired by Swiggy and Zomato — built with Java, JSP, JDBC, and MySQL on a clean MVC architecture.*

<br>

![Java](https://img.shields.io/badge/Java-17-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)
![JSP](https://img.shields.io/badge/JSP-Servlets-2965F1?style=for-the-badge&logo=java&logoColor=white)
![JDBC](https://img.shields.io/badge/JDBC-Database-1B7A43?style=for-the-badge&logo=databricks&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Tomcat](https://img.shields.io/badge/Tomcat-10-F8DC75?style=for-the-badge&logo=apachetomcat&logoColor=black)
![Maven](https://img.shields.io/badge/Maven-Build-C71A36?style=for-the-badge&logo=apachemaven&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-000000?style=for-the-badge)

<br>

[Overview](#-overview) · [Features](#-features) · [Architecture](#-system-architecture) · [Database](#-database-design) · [Installation](#%EF%B8%8F-installation) · [Roadmap](#-roadmap)

</div>

<br>

---

## 📖 Overview

**Fresh Fare** is a complete food delivery management system that enables customers to browse restaurants, order food, manage their cart, and track order history — while giving administrators full control over restaurants, menus, and users, and delivery agents a dedicated portal for managing assigned deliveries.

The application is built on the **Model–View–Controller (MVC)** pattern using core Java EE technologies, prioritizing clean separation of concerns, maintainability, and scalability.

| | |
|---|---|
| **Architecture** | MVC (Servlets · JSP · DAO · MySQL) |
| **User Roles** | Customer · Admin · Delivery Agent |
| **Primary Goal** | Demonstrate enterprise-grade Java web development end-to-end |

<br>

## 🎯 Objectives

- Build a complete, role-based food ordering platform
- Implement secure, session-based authentication and authorization
- Provide full restaurant and menu management for admins
- Support cart management, checkout, and order tracking for customers
- Enable real-time delivery status updates for delivery agents
- Demonstrate the MVC pattern using Servlets, JSP, and JDBC

<br>

---

## 👥 User Roles

<table>
<tr>
<td width="33%" valign="top">

### 👤 Customer
- Register & log in
- Browse restaurants & menus
- Add items to cart
- Checkout & select payment
- Place & track orders
- View order history
- Manage profile

</td>
<td width="33%" valign="top">

### 👨‍💼 Admin
- View dashboard & statistics
- Add, edit, delete restaurants
- Activate/deactivate restaurants
- Manage menu items
- View & manage all orders
- Manage users

</td>
<td width="33%" valign="top">

### 🛵 Delivery Agent
- Log in to delivery portal
- View assigned orders
- Accept & pick up deliveries
- Update delivery status
- Mark orders delivered
- View delivery history

</td>
</tr>
</table>

<br>

## ✨ Features

<details open>
<summary><strong>Customer Module</strong></summary>
<br>

Registration & login · Home & restaurant listing · Restaurant details & menus · Food images · Cart management (add / update quantity / remove) · Checkout & payment selection · Order placement & confirmation · Order history · Profile management · Logout

</details>

<details open>
<summary><strong>Admin Module</strong></summary>
<br>

Secure admin login · Dashboard with analytics · Restaurant CRUD · Menu CRUD & availability toggling · Order management · User management · Restaurant activation controls

</details>

<details open>
<summary><strong>Delivery Module</strong></summary>
<br>

Delivery agent login · Dashboard · Assigned order queue · Status updates · Delivery history

</details>

<br>

---

## 🛠 Technology Stack

| Layer | Technologies |
|---|---|
| **Backend** | Java 17 · Servlets · JSP · JDBC |
| **Frontend** | HTML5 · CSS3 · JSP · JavaScript |
| **Database** | MySQL 8.0 |
| **Build Tool** | Maven |
| **Server** | Apache Tomcat 10 |
| **Version Control** | Git · GitHub |

<br>

## 🏗 System Architecture

```mermaid
flowchart TD
    A[Customer] --> B[Browse Restaurants]
    B --> C[View Menu]
    C --> D[Add to Cart]
    D --> E[Checkout]
    E --> F[Place Order]
    F --> G{Order Created}
    G --> H[Admin: Review & Assign]
    G --> I[Delivery Agent: Accept & Deliver]
    H --> J[(MySQL Database)]
    I --> J
```

## 🏛 MVC Architecture

```mermaid
flowchart LR
    A[Browser] --> B[JSP Views]
    B --> C[Servlets — Controller]
    C --> D[DAO Layer]
    D --> E[(MySQL Database)]
```

<br>

---

## 📂 Project Structure

```
FreshFare/
├── src/main/java/
│   ├── com.tap.servlets            # Customer-facing servlets
│   ├── com.tap.AdminServlets       # Admin controllers
│   ├── com.tap.DeliveryServlets    # Delivery agent controllers
│   ├── com.tap.PaymentServlets     # Payment handling
│   ├── com.tap.DAO                 # DAO interfaces
│   ├── com.tap.DAOImpl             # DAO implementations
│   ├── com.tap.model               # POJOs / entities
│   ├── com.tap.utils               # Shared utilities
│   └── com.tap.testing             # Test classes
│
├── webapp/
│   ├── admin/                      # Admin JSP views
│   ├── views/                      # Customer JSP views
│   ├── delivery/                   # Delivery agent JSP views
│   ├── css/                        # Stylesheets
│   ├── images/                     # Static assets
│   └── WEB-INF/                    # Configuration & deployment descriptors
│
├── pom.xml
└── README.md
```

<br>

## 📦 Modules at a Glance

| Customer | Admin | Delivery |
|---|---|---|
| Authentication | Dashboard | Login |
| Restaurants | Restaurants | Dashboard |
| Menus | Menus | Assigned Orders |
| Cart | Users | Delivery Status |
| Checkout | Orders | Delivery History |
| Orders | Statistics | |
| Profile | | |

<br>

---

## 🗄 Database Design

### Core Tables

`User` · `Restaurant` · `Menu` · `Cart` · `Order` · `OrderItem` · `DeliveryAgent` · `DeliveryAssignment` · `Payment`

### Entity Relationships

```mermaid
erDiagram
    USER ||--o{ ORDER : places
    USER ||--o{ CART : owns
    RESTAURANT ||--o{ MENU : offers
    MENU ||--o{ ORDERITEM : "included in"
    ORDER ||--o{ ORDERITEM : contains
    DELIVERYAGENT ||--o{ DELIVERYASSIGNMENT : handles
    DELIVERYASSIGNMENT ||--|| ORDER : fulfills
    ORDER ||--|| PAYMENT : "paid via"
```

<br>

---

## 🔄 Workflows

<table>
<tr>
<td valign="top" width="33%">

**Customer Journey**

Register → Login → Browse Restaurants → View Menu → Add to Cart → Checkout → Choose Payment → Place Order → Order Success → Order History

</td>
<td valign="top" width="33%">

**Admin Journey**

Login → Dashboard → Manage Restaurants / Orders → Manage Menus → Manage Users → View Statistics

</td>
<td valign="top" width="33%">

**Delivery Journey**

Login → Dashboard → View Assigned Orders → Accept → Reach Restaurant → Pick Up → Out for Delivery → Delivered

</td>
</tr>
</table>

### Complete Order Lifecycle

```
Pending → Admin Review → Agent Assigned → Preparing → Picked Up → Out for Delivery → Delivered
```

### Authentication Flow

```
Login → Session Created → Access Protected Pages → Logout → Session Destroyed
```

<br>

---

## ⚙️ Installation

**1. Clone the repository**
```bash
git clone https://github.com/yourusername/FreshFare.git
cd FreshFare
```

**2. Import into Eclipse**

Import as an *Existing Maven Project*.

**3. Set up the database**

Create a MySQL database and run the provided schema script.

**4. Configure credentials**

Update your database connection details in `DBConnection.java`.

**5. Deploy & run**

Deploy to Apache Tomcat 10, then visit:

```
http://localhost:8080/FreshFare
```

<br>

---

## 📸 Screenshots

> Replace the placeholders below with actual screenshots once available.

<table>
<tr>
<td align="center" width="25%"><img src="docs/screenshots/login.png.jpg" width="100%"/><br><sub>Customer Login</sub></td>
<td align="center" width="25%"><img src="docs/screenshots/home.jpg" width="100%"/><br><sub>Home</sub></td>
<td align="center" width="25%"><img src="docs/screenshots/restaurants.jpg" width="100%"/><br><sub>Restaurants</sub></td>
<td align="center" width="25%"><img src="docs/screenshots/menu.jpg" width="100%"/><br><sub>Menu</sub></td>
</tr>
<tr>
<td align="center"><img src="docs/screenshots/cart.png" width="100%"/><br><sub>Cart</sub></td>
<td align="center"><img src="docs/screenshots/checkout.png" width="100%"/><br><sub>Checkout</sub></td>
<td align="center"><img src="docs/screenshots/orders.png" width="100%"/><br><sub>Orders</sub></td>
<td align="center"><img src="docs/screenshots/profile.png" width="100%"/><br><sub>Profile</sub></td>
</tr>
<tr>
<td align="center"><img src="docs/screenshots/admin-dashboard.png" width="100%"/><br><sub>Admin Dashboard</sub></td>
<td align="center"><img src="docs/screenshots/manage-restaurants.png" width="100%"/><br><sub>Manage Restaurants</sub></td>
<td align="center"><img src="docs/screenshots/manage-orders.png" width="100%"/><br><sub>Manage Orders</sub></td>
<td align="center"><img src="docs/screenshots/delivery-dashboard.png" width="100%"/><br><sub>Delivery Dashboard</sub></td>
</tr>
</table>

<br>

---

## 🚀 Roadmap

| Category | Planned Enhancements |
|---|---|
| **Framework** | Spring Boot migration · Hibernate/JPA · Spring Security |
| **API** | REST API layer · React frontend · Mobile app |
| **Payments** | Razorpay & Stripe integration |
| **Location** | Google Maps API · Live delivery tracking |
| **Engagement** | Email/SMS/push notifications · Coupons & offers · Wishlist · Reviews & ratings |
| **Intelligence** | Recommendation engine · AI chatbot |
| **Platform** | Restaurant owner portal · Analytics dashboard with revenue charts |
| **DevOps** | Docker · Kubernetes · CI/CD pipeline · AWS deployment · Redis cache · Elasticsearch |

<br>

## 📚 Learning Outcomes

This project demonstrates practical, interview-relevant command of:

MVC architecture · Servlets & JSP · JDBC & the DAO pattern · CRUD operations · Session management · Authentication & authorization · Relational database design · Responsive UI design · Multi-role application development · Maven project structuring · Enterprise Java web development

<br>

---

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/your-feature`)
3. Commit your changes
4. Push to your branch
5. Open a Pull Request

<br>

## 👨‍💻 Author

**Bharath Kumar**
Full Stack Java Developer

`Java` · `Spring Boot` · `JSP` · `Servlets` · `JDBC` · `MySQL` · `HTML` · `CSS` · `JavaScript` · `Git` · `GitHub`

<br>

## 📄 License

Licensed under the **MIT License**.

<br>

<div align="center">

If this project helped you, consider giving it a ⭐ on GitHub.

**Happy Coding! 🚀**

</div>
