# Java & JSP Lab Programs

A collection of lab programs covering Java GUI programming (AWT/Swing, event handling, JDBC) and server-side web programming with JSP, plus basic Java networking. Organized into **Part A** (core Java / Swing / JDBC) and **Part B** (JSP / networking).

## Table of Contents

- [Prerequisites](#prerequisites)
- [Repository Structure](#repository-structure)
- [Part A — Core Java, Swing & JDBC](#part-a--core-java-swing--jdbc)
- [Part B — JSP & Networking](#part-b--jsp--networking)
- [Database Setup](#database-setup)
- [Running the JSP Programs](#running-the-jsp-programs)
- [Status / To-Do](#status--to-do)

## Prerequisites

| Tool | Required For | Notes |
|---|---|---|
| JDK 8 or later | All programs | `javac` / `java` on your PATH |
| Apache Tomcat 9/10 (or any Servlet/JSP container) | `Sample_order_form`, `Login-System`, `Currency-converter-application`, `admission.jsp`, `mysql_validate.jsp` | Deploy under `webapps/` |
| A relational database (MySQL, etc.) | `JDBCExample.java`, `admission.jsp`, `mysql_validate.jsp` | Create the schema described below |
| JDBC driver JAR (e.g. `mysql-connector-j-x.x.x.jar`) | Same as above | Place in classpath / `WEB-INF/lib` |

## Repository Structure

```
.
├── Client-server-communication/      # Part B #7 — TCP/IP client-server
│   ├── Server.java
│   └── Client.java
├── Currency-converter-application/   # Part B #3 — Currency converter
│   └── currencyConverter.jsp
├── Login-System/                     # Part B #2 — Login, session maintained
│   ├── login.jsp
│   └── welcome.jsp
├── Sample_order_form/                # Part B #1 — Order form (Item, Price, Qty, Total)
│   └── orderForm.jsp
├── BasicCalculator.java              # Part A #3 — Calculator (GridLayout)
├── CheckBoxDemo.java                 # Part A #6 — JCheckBox demo
├── IPAddress.java                    # Part B #8 — IP address finder
├── IceCreamMenuAWT.java              # Part A #4 — Ice-cream menu form
├── JDBCExample.java                  # Part A #8 — JDBC insert & update
├── KeyboardEventExample.java         # Part A #2 — Keyboard events
├── Main.java                         # Part A #7 — Name/phone lookup (see note below)
├── MouseAdapterExample.java          # Part A #1 — Mouse events via adapter classes
├── RadioButtonDemo.java              # Part A #5 — JRadioButton demo
├── admission.jsp                     # Part B #5 — Admission form → DB
├── mysql_validate.jsp                # Part B #4 — Email validation against DB
└── README.md
```

> **Note:** `Main.java` is assumed to be the Part A #7 name/phone lookup program based on the current file list — rename it (e.g. `PhoneBookLookup.java`) if it's actually something else.

## Part A — Core Java, Swing & JDBC

| # | Program | File | Key Concepts |
|---|---|---|---|
| 1 | Mouse events via adapter classes | `MouseAdapterExample.java` | `MouseAdapter`, `MouseMotionAdapter`, `mousePressed`/`mouseReleased`/`mouseMoved` |
| 2 | Keyboard events | `KeyboardEventExample.java` | `KeyListener`/`KeyAdapter`, `keyTyped`/`keyPressed`/`keyReleased` |
| 3 | Basic calculator | `BasicCalculator.java` | `GridLayout`, `ActionListener`, `JButton`, `JTextField` |
| 4 | Ice-cream menu form | `IceCreamMenuAWT.java` | Flavor selection UI, `JLabel` to display the choice |
| 5 | JRadioButton demo | `RadioButtonDemo.java` | `ButtonGroup`, `ItemListener`/`ActionListener` |
| 6 | JCheckBox demo | `CheckBoxDemo.java` | Multiple selections, `ItemListener` |
| 7 | Name/phone lookup from a file | `Main.java` | File I/O, searching a stored name/phone list |
| 8 | JDBC insert & update | `JDBCExample.java` | `DriverManager`, `Connection`, `PreparedStatement` |

**Compiling & running a Swing program:**
```bash
javac MouseAdapterExample.java
java MouseAdapterExample
```

**Running the JDBC program:**
```bash
javac -cp .:mysql-connector-j-8.x.x.jar JDBCExample.java
java  -cp .:mysql-connector-j-8.x.x.jar JDBCExample
```
(On Windows, replace `:` with `;` in the classpath.)

## Part B — JSP & Networking

| # | Program | Location | Key Concepts |
|---|---|---|---|
| 1 | Order form (Item, Price, Quantity, Total Price) | `Sample_order_form/` | HTML form + JSP expressions to compute total |
| 2 | Login with session data | `Login-System/` | `HttpSession`, `setAttribute`/`getAttribute` |
| 3 | Currency converter | `Currency-converter-application/` | `<select>` dropdowns, JSP-side conversion |
| 4 | Email validation against DB | `mysql_validate.jsp` | Regex validation + JDBC lookup |
| 5 | Admission form → DB | `admission.jsp` | JDBC `INSERT` into an `admissions` table |
| 6 | Registration form with JavaBeans | *not yet in repo* | `<jsp:useBean>`, `setProperty`/`getProperty` |
| 7 | TCP/IP client-server | `Client-server-communication/` | `ServerSocket`, `Socket`, I/O streams |
| 8 | Resolve a website's IP address | `IPAddress.java` | `InetAddress.getByName()` |

**Running the socket program:**
```bash
cd Client-server-communication
javac Server.java Client.java
java Server        # start this first, in one terminal
java Client         # then this, in another terminal
```

**Running the IP address finder:**
```bash
javac IPAddress.java
java IPAddress www.example.com
```

## Database Setup

Programs that touch a database (`JDBCExample.java`, `admission.jsp`, `mysql_validate.jsp`) expect a schema similar to:

```sql
CREATE DATABASE lab_db;
USE lab_db;

CREATE TABLE students (
  id    INT AUTO_INCREMENT PRIMARY KEY,
  name  VARCHAR(100),
  email VARCHAR(100)
);

CREATE TABLE admissions (
  id     INT AUTO_INCREMENT PRIMARY KEY,
  name   VARCHAR(100),
  course VARCHAR(100),
  phone  VARCHAR(20)
);
```

Update the JDBC connection URL, username, and password at the top of each `.java`/`.jsp` file to match your local database (e.g. `jdbc:mysql://localhost:3306/lab_db`).

## Running the JSP Programs

1. Install Apache Tomcat and start it (`startup.sh` / `startup.bat`).
2. Copy `Sample_order_form/`, `Login-System/`, `Currency-converter-application/`, `admission.jsp`, and `mysql_validate.jsp` into `<TOMCAT_HOME>/webapps/labprograms/`.
3. Drop the JDBC driver JAR into `<TOMCAT_HOME>/webapps/labprograms/WEB-INF/lib/` for `admission.jsp` and `mysql_validate.jsp`.
4. Open a browser to `http://localhost:8080/labprograms/<file>.jsp`.

## Status / To-Do

- [ ] Add the Registration Form + JavaBeans program (Part B #6)
- [ ] Confirm `Main.java` is the Part A #7 phone-lookup program, and rename it if not
- [ ] Add setup instructions specific to each JSP folder's entry file, if they differ from the names above
