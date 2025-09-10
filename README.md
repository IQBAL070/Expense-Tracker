---

# 💰 Expense Tracker Application

A web-based application built using **Spring MVC, JSP, and PostgreSQL** to manage personal expenses. Users can securely log in, add expenses, categorize them, and view their financial history with ease.

---

## 🚀 Features

* 🔐 **User Authentication** – Register/Login with session management
* ➕ **Add Expense** – Record expense with name, amount, description, and date
* 📝 **Update/Delete Expense** – Modify or remove existing expenses
* 📊 **Expense Categories** – Categorize (Food, Travel, Bills, etc.)
---

## 🛠 Tech Stack

* **Backend:** Spring MVC, Spring Core
* **Frontend:** JSP, HTML, CSS
* **Database:** PostgreSQL
* **ORM:** Hibernate / JPA
* **Build Tool:** Maven
* **Server:** Apache Tomcat

---

## 🏗️ Architecture

**MVC Pattern**

* **Model:** Entities (Expense, User) managed using Hibernate/JPA
* **View:** JSP pages with Bootstrap styling
* **Controller:** Spring MVC controllers handling requests and responses
---

## ⚙️ Installation & Setup

### 1️⃣ Clone Repository

```bash
git clone https://github.com/your-username/expense-tracker.git
cd expense-tracker
```

### 2️⃣ Configure Database (PostgreSQL)

* Create a database:

```sql
CREATE DATABASE expense_tracker;
```

* Update `application.properties` (or `hibernate.cfg.xml`) with your PostgreSQL credentials:

```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/expense_tracker
spring.datasource.username=your_username
spring.datasource.password=your_password
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
```

### 3️⃣ Build & Run

```bash
mvn clean install
mvn spring-boot:run
```

### 4️⃣ Access Application

Open in browser:

```
http://localhost:8080/expense-tracker
```

---

## 📂 Project Structure

```
src/main/java/com/expensetracker
│── controller       # Spring MVC controllers
│── model            # Entities (User, Expense)
│── repository       # DAO / Repository interfaces
│── service          # Business logic layer
│── config           # Hibernate, DB configurations
│
src/main/webapp/WEB-INF/jsp
│── login.jsp
│── register.jsp
│── addExpense.jsp
```

---

## 🔮 Future Enhancements

* 📊 Generate expense reports (PDF/Excel)
* 📱 Responsive UI with modern frontend framework (React/Angular)
* 📌 Multi-user role support (Admin/User)
* 📤 Export data for financial planning

---

## 🧑‍💻 Author

**IQBAL SHAIKH** 

---
