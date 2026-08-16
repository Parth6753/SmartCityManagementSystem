# Smart City Management System

> A Java-based console application for managing citizen complaints, officers, assignments, evidence, analytics, reporting, and administrative operations using MySQL, JDBC, SQL, and custom data structures.

---

## Overview

**Smart City Management System** is a role-based municipal complaint management application developed using **Java, JDBC, MySQL, SQL, and custom data structures**.

The system simulates a real-world smart-city complaint workflow where:

- Citizens can submit and track complaints.
- Officers can manage assigned complaints and workloads.
- Administrators can manage users, officers, complaints, analytics, reports, and system operations.
- Custom data structures are integrated into real application workflows for complaint searching, prioritization, history tracking, workload management, reporting, and system analytics.

The project combines **Java, Object-Oriented Programming, Data Structures, Database Management Systems, JDBC, SQL, and problem solving** into one practical application.

---

# Key Features

- Role-based User, Officer, and Admin portals
- Complaint registration and tracking
- Complaint status management
- Officer assignment and workload management
- Priority complaint management
- Complaint history tracking
- Evidence management
- Advanced complaint analytics
- Officer workload analysis
- System performance monitoring
- Advanced reporting
- Resolved complaint exports
- Custom data structure implementations
- MySQL database integration through JDBC
- Stored procedure integration
- Report caching
- Workload hashing
- System metrics graph
- Administrative activity logging

---

# System Roles

The application provides three primary roles:

```text
                    SMART CITY MANAGEMENT SYSTEM
                              |
              +---------------+---------------+
              |               |               |
             USER           OFFICER          ADMIN
              |               |               |
          Complaints       Assignment       Management
          Tracking         Workload         Analytics
          Evidence         Status           Reports
          Priority         History          Operations
```

---

# User Dashboard

The User portal provides citizens with tools to submit, track, and manage their complaints.

## Available Functions

### 1. Lodge New Complaint
Users can submit a new complaint by providing the required complaint information.

### 2. View Complaint History
Displays the user's previous complaints and their associated information.

### 3. View Advanced Complaint History
Provides access to the more detailed complaint-history functionality implemented in the system.

### 4. Track Complaint Status
Allows users to monitor the current status of submitted complaints.

### 5. Manage Priority Queue
Users can manage complaints through the application's priority-oriented queue functionality.

### 6. Update Area
Users can update their registered area information.

### 7. Add Evidence
Users can associate evidence with a complaint, including evidence type, URL, and description.

### 8. View Evidence for Complaint
Displays evidence associated with a selected complaint.

### 9. List All Your Evidence
Displays evidence submitted by the current user.

### 10. Logout
Ends the current user session.

### 11. Back to User Portal
Returns to the appropriate user-level menu.

### 12. Quick Evidence Upload
Provides a faster workflow for submitting complaint evidence.

---

# Officer Dashboard

The Officer portal focuses on complaint processing, workload management, and complaint resolution.

## Available Functions

### 1. View Assigned Complaints
Displays complaints assigned to the logged-in officer.

### 2. Update Complaint Status
Officers can update the status of complaints assigned to them.

### 3. View Current Workload
Displays the officer's current complaint workload.

### 4. Advanced Workload Analysis
Provides detailed workload and officer-performance analysis.

### 5. View Complaint History
Allows officers to inspect complaint history.

### 6. View Advanced Complaint History
Provides additional complaint-history functionality.

### 7. Search Complaint in Tree
Uses the custom **Complaint Binary Search Tree** to search complaints by complaint ID.

### 8. Manage Priority Tasks
Provides task and priority-management functionality for officers.

### 9. Data Structure Operations
Provides access to the application's implemented data structures.

### 10. Logout
Ends the officer session.

### 11. Back to Main Menu
Returns to the main application menu.

---

# Admin Dashboard

The Admin portal provides system-wide management, analytics, reporting, and administrative functionality.

## Available Functions

### 1. Manage Users
Administrators can add and delete users.

### 2. Manage Officers
Administrators can add and delete officers.

### 3. View All Complaints
Displays complaints across the system.

### 4. Advanced Complaint Analytics
Provides system-wide complaint statistics.

### 5. System Performance Dashboard
Provides system-level performance information.

### 6. Optimize Officer Assignments
Supports workload-aware officer assignment.

### 7. Export Advanced Complaints Report
Generates advanced complaint reporting data.

### 8. Export Resolved Complaints
Exports information about resolved complaints.

### 9. Manage Data Structures
Provides access to custom data-structure operations.

### 10. Generate Comprehensive Report
Generates consolidated reporting information.

### 11. Logout
Ends the administrator session.

### 12. Back to Main Menu
Returns to the main application menu.

---

# Data Structures

A major component of this project is the implementation of custom data structures and their integration into real application workflows.

## 1. ComplaintQueue

A circular queue used for complaint processing.

**Operations:**
- `enqueue()`
- `dequeue()`
- `isEmpty()`
- `getSize()`

---

## 2. ComplaintStack

A stack used to maintain complaint history.

**Operations:**
- `push()`
- `pop()`
- `displayHistory()`

The implementation uses linked nodes and provides LIFO-based history access.

---

## 3. ComplaintBinaryTree

A Binary Search Tree used for complaint storage and searching.

Complaints are organized using their complaint IDs.

**Operations:**
- Insert complaint
- Search complaint by ID
- In-order traversal
- Update complaint status

The in-order traversal displays complaints sorted by complaint ID.

---

## 4. OfficerLinkedList

A linked list used to maintain officer records.

**Operations:**
- Add officer
- Find officer
- Display officers
- Get officer count
- Find officer with least workload
- Update officer workload

The structure supports workload-aware officer assignment.

---

## 5. ReportGeneratorHashMap

A custom hash-table implementation used for report caching.

**Features:**
- Store reports using keys
- Retrieve reports
- Collision handling through chaining
- Dynamic resizing
- Load-factor monitoring
- Cache statistics
- Access-count tracking
- Cache clearing

---

## 6. WorkloadHashTable

A custom hash-table structure for officer workload information.

It stores:
- Officer username
- Active complaints
- Resolved complaints

**Operations:**
- Insert/update workload information
- Retrieve officer workload
- Display workload statistics

---

## 7. SystemMetricsGraph

A graph-based structure used to represent system metrics.

Each graph node contains:
- Area
- Complaint category
- Complaint count
- Resolution rate

The graph uses an adjacency matrix for edges.

**Operations:**
- Add metric vertex
- Add weighted edge
- Display system overview
- Identify critical areas

---

## 8. TaskQueue

A dedicated queue structure used for task and priority management within the application.

---

## 9. AdminActivityLog

A bounded linked-list structure for recording administrative activity.

Each activity contains:
- Action
- Description
- Timestamp

**Operations:**
- Log activity
- Display recent activity
- Display all activity
- Check whether the log is empty
- Get log size
- Clear activity log

---

# Data Structure Summary

| Structure | Application Usage |
|---|---|
| Queue | Complaint / priority processing |
| Stack | Complaint history |
| Binary Search Tree | Complaint search and sorted traversal |
| Linked List | Officers and admin activity |
| Hash Map | Report caching |
| Hash Table | Officer workload management |
| Graph | System metrics and critical-area analysis |
| Task Queue | Priority/task management |

---

# Database Management System

The project uses **MySQL/MariaDB** as its relational database and connects to it through **JDBC**.

The database layer is separated into a dedicated `DBMS` package.

```text
src/
└── DBMS/
    ├── DBConnection.java
    ├── DBTest.java
    └── ProcedureHelper.java
```

---

# JDBC Integration

The project uses JDBC for communication between Java and the database.

The database layer manages:

- Database connections
- Callable statements
- Result sets
- Stored procedure execution
- Connection cleanup

`ProcedureHelper` implements `AutoCloseable` for safe connection cleanup.

---

# Stored Procedures

The Java database layer integrates multiple stored procedures.

## Complaint Operations

### InsertComplaint
Adds a new complaint.

### UpdateComplaintStatus
Updates the status of an existing complaint.

---

## Analytics

### GetComplaintAnalytics
Returns:
- Total complaints
- Pending complaints
- In-progress complaints
- Resolved complaints
- Total users
- Total officers

### GetOfficerPerformance
Returns:
- Officer username
- Active complaints
- Resolved complaints
- Workload rank
- Load status

---

## Evidence

### AddEvidence
Adds evidence associated with a complaint.

### CreateEvidenceTable
Creates the evidence table.

### ResetEvidenceTable
Resets the evidence table.

---

## User Management

### InsertUser
Creates a new user.

### DeleteUser
Deletes a user.

---

## Officer Management

### InsertOfficer
Creates a new officer.

### DeleteOfficer
Deletes an officer.

---

# Database Workflow

```text
Java Application
       |
       v
    JDBC
       |
       v
ProcedureHelper
       |
       v
CallableStatement
       |
       v
Stored Procedures
       |
       v
    MySQL
       |
       v
Tables / Reports / Analytics
```

---

# Java Architecture

```text
src/
├── DBMS/
│   ├── DBConnection.java
│   ├── DBTest.java
│   └── ProcedureHelper.java
│
└── DS/
    ├── AdminActivityLog.java
    ├── ComplaintBinaryTree.java
    ├── ComplaintQueue.java
    ├── ComplaintStack.java
    ├── OfficerLinkedList.java
    ├── ReportGeneratorHashMap.java
    ├── SystemMetricsGraph.java
    ├── TaskQueue.java
    └── WorkloadHashTable.java
```

---

# Java Concepts Demonstrated

- Classes and objects
- Object-Oriented Programming
- Encapsulation
- Constructors
- Inner classes
- Interfaces
- `AutoCloseable`
- Exception handling
- Recursion
- Arrays
- Linked nodes
- JDBC
- Callable statements
- Result sets
- Modular package organization

---

# Complaint Lifecycle

```text
User
  |
  | Lodge Complaint
  v
Complaint Created
  |
  | Officer Assignment
  v
Assigned Officer
  |
  | Status Update
  v
In Progress
  |
  | Resolution
  v
Resolved
  |
  +-------> History
  |
  +-------> Analytics
  |
  +-------> Reports
```

---

# Officer Assignment

Officer assignment uses information such as:

- Area
- Complaint category
- Current workload

The custom `OfficerLinkedList` supports finding an officer with the lowest workload for a matching area/category combination.

---

# Complaint Search

Complaints can be searched through the custom Binary Search Tree.

```text
                 Complaint ID
                      |
            +---------+---------+
            |                   |
         Smaller             Larger
            |                   |
       Left subtree       Right subtree
```

---

# Report Caching

The `ReportGeneratorHashMap` implements a custom report cache with:

- Hashing
- Collision chaining
- Dynamic resizing
- Load-factor management
- Report retrieval
- Access counters
- Cache statistics
- Cache clearing

---

# Workload Management

Officer workload is stored using a custom hash-table implementation.

```text
Officer
├── Active Complaints
└── Resolved Complaints
```

---

# System Metrics

`SystemMetricsGraph` represents system metrics using graph vertices and an adjacency matrix.

Each metric node contains:

- Area
- Category
- Complaint count
- Resolution rate

The system can calculate average resolution rates and identify areas/categories with comparatively low resolution rates and significant complaint volume.

---

# Administrative Activity

`AdminActivityLog` records administrative activity using a bounded linked-list structure.

```text
Timestamp
Action
Description
```

Recent activity can be displayed separately from the complete activity history.

---

# Reporting

The project includes reporting functionality for:

- Advanced complaint reports
- Resolved complaints
- Comprehensive reports
- Report caching
- Report access statistics

---

# Project Structure

```text
Smart_City_Management_System/
│
├── src/
│   ├── DBMS/
│   │   ├── DBConnection.java
│   │   ├── DBTest.java
│   │   └── ProcedureHelper.java
│   │
│   └── DS/
│       ├── AdminActivityLog.java
│       ├── ComplaintBinaryTree.java
│       ├── ComplaintQueue.java
│       ├── ComplaintStack.java
│       ├── OfficerLinkedList.java
│       ├── ReportGeneratorHashMap.java
│       ├── SystemMetricsGraph.java
│       ├── TaskQueue.java
│       └── WorkloadHashTable.java
│
├── smart_city_sql.sql
├── add_evidence_procedure.sql
├── check_procedure.sql
│
├── advanced_complaints_report.csv
├── resolved_complaints.csv
│
└── lib/
    └── mysql-connector-j-8.1.0.jar
```

---

# Technology Stack

### Programming
- Java
- Object-Oriented Programming
- JDBC

### Database
- MySQL / MariaDB
- SQL
- Stored Procedures

### Data Structures
- Queue
- Stack
- Binary Search Tree
- Linked List
- Hash Map
- Hash Table
- Graph
- Adjacency Matrix

### Development
- IntelliJ IDEA
- MySQL Connector/J

---

# Setup

## Requirements

- Java JDK
- MySQL or MariaDB
- IntelliJ IDEA or another Java IDE
- MySQL Connector/J

## 1. Clone the Repository

```bash
git clone https://github.com/Gaurav10806/Smart_City_Management_System.git
cd Smart_City_Management_System
```

## 2. Create the Database

```sql
CREATE DATABASE smart_city;
```

## 3. Import the SQL File

Import:

```text
smart_city_sql.sql
```

into the `smart_city` database.

## 4. Configure Database Credentials

Update the database connection configuration in:

```text
src/DBMS/DBConnection.java
```

with your local MySQL credentials.

## 5. Configure JDBC Driver

Make sure MySQL Connector/J is available to the project.

The repository contains:

```text
lib/mysql-connector-j-8.1.0.jar
```

## 6. Run the Application

Open the project in your Java IDE and run the application's main entry point.

The console application will provide the appropriate role-based menus.

---

# Example Admin Menu

```text
=== ADMIN DASHBOARD ===

1. Manage Users (Add/Delete)
2. Manage Officers (Add/Delete)
3. View All Complaints
4. Advanced Complaint Analytics
5. System Performance Dashboard
6. Optimize Officer Assignments
7. Export Advanced Complaints Report
8. Export Resolved Complaints
9. Manage Data Structures
10. Generate Comprehensive Report
11. Logout
12. Back to Main Menu
```

# Example Officer Menu

```text
=== OFFICER DASHBOARD ===

1. View Assigned Complaints
2. Update Complaint Status
3. View Current Workload
4. Advanced Workload Analysis
5. View Complaint History (Basic)
6. View Advanced Complaint History
7. Search Complaint in Tree
8. Manage Priority Tasks
9. Data Structure Operations
10. Logout
11. Back to Main Menu
```

# Example User Menu

```text
=== USER DASHBOARD ===

1. Lodge New Complaint
2. View Complaint History (Basic)
3. View Advanced Complaint History
4. Track Complaint Status
5. Manage Priority Queue
6. Update Area
7. Add Evidence
8. View Evidence for Complaint
9. List All Your Evidence
10. Logout
11. Back to User Portal
12. Quick Evidence Upload
```

---

# DSA and DBMS Integration

One of the main objectives of the project is connecting theoretical concepts with practical application functionality.

```text
                    APPLICATION
                         |
        +----------------+----------------+
        |                |                |
       USER           OFFICER           ADMIN
        |                |                |
        v                v                v
   Complaints        Workload         Analytics
   Evidence          Assignment       Reports
   Priority          History          Management
        |                |                |
        +----------------+----------------+
                         |
                         v
              CUSTOM DATA STRUCTURES
                         |
       +---------+-------+-------+---------+
       |         |       |       |         |
     Queue     Stack    BST    Hashing    Graph
       |         |       |       |         |
       +---------+-------+-------+---------+
                         |
                         v
                       JDBC
                         |
                         v
                    MySQL DB
```

---

# Learning Objectives

This project demonstrates practical understanding of:

- Java programming
- Object-Oriented Programming
- Data Structures and Algorithms
- Database Management Systems
- JDBC
- SQL
- Stored Procedures
- Database-driven application design
- Role-based application workflows
- Searching and sorting concepts
- Hashing
- Graph representation
- Queue and stack operations
- Linked-list implementation
- Recursive tree operations
- Report generation
- Workload analysis
- System analytics

---

# Highlights

### Java
A complete console-based application with multiple user roles and modular Java packages.

### DBMS
Real database connectivity using JDBC, SQL, stored procedures, and reporting operations.

### DSA
Multiple custom data structures are implemented and connected to actual application requirements.

### Problem Solving
The project applies data structures to realistic problems such as:

- Complaint prioritization
- Complaint searching
- Complaint history
- Officer assignment
- Workload tracking
- Report caching
- System analytics
- Administrative logging

---

# Future Improvements

Possible future extensions include:

- Web-based interface
- REST API layer
- Mobile client
- Real-time notifications
- Cloud database deployment
- Advanced analytics visualization
- Automated complaint categorization
- AI-assisted complaint classification
- Geospatial visualization

---

# Author

**Gaurav Soni**

Computer Science Engineering Student

GitHub: https://github.com/Gaurav10806/Smart_City_Management_System

---

# License

No license has currently been specified for this repository.
