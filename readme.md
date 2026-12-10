# ☁️ SAP BTP Employee Management Application (btp_emp)

A cloud-based Employee Management application developed using **SAP Cloud Application Programming Model (CAP)** and deployed on **SAP Business Technology Platform (SAP BTP)**. The project demonstrates CAP-based backend development, CDS data modelling, OData service exposure, SAP HANA Cloud integration, HDI containers, and cross-container database access.

The application is designed to demonstrate how SAP CAP applications can interact with existing enterprise database objects through secure cross-container access and expose business data through OData services.

## 📌 Project Overview

The `btp_emp` project is a backend-focused SAP BTP application built using Node.js and SAP CAP.

It implements an Employee Management data model with Employee and Department entities. The application uses SAP HANA Cloud for database integration and demonstrates accessing existing database objects from a separate HDI container using synonyms and database roles.

The project also explores application deployment through the Cloud Foundry environment using the Multi-Target Application (MTA) approach.

## ✨ Key Features

- 🚀 **SAP CAP Backend Development:** Developed backend services using SAP Cloud Application Programming Model.
- 🗂️ **CDS Data Modelling:** Created Employee and Department entities using Core Data Services (CDS).
- 🔗 **OData Service Exposure:** Exposed application entities through OData V4 services.
- 🗄️ **SAP HANA Cloud Integration:** Integrated the CAP application with SAP HANA Cloud.
- 📦 **HDI Container Integration:** Worked with HDI containers for database deployment and management.
- 🔐 **Cross-Container Access:** Configured access to database objects residing in an external HDI container.
- 🔄 **Database Synonyms:** Used synonyms to reference existing database views across containers.
- 🛡️ **Database Roles and Privileges:** Configured object-owner and application-user permissions for database access.
- ☁️ **Cloud Foundry Deployment:** Prepared and deployed the application using MTA build and deployment tools.

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| SAP BTP | Cloud application platform |
| SAP CAP | Backend application development |
| Node.js | Runtime environment |
| JavaScript | Backend development |
| CDS | Data modelling and service definitions |
| SAP HANA Cloud | Enterprise database |
| HDI Containers | Database isolation and deployment |
| OData V4 | Service communication |
| Cloud Foundry | Application deployment |
| MTA | Multi-target application packaging |
| SAP Business Application Studio | Development environment |

## 🏗️ Project Architecture

The application follows a layered architecture using SAP CAP and SAP HANA Cloud.

```text
              SAP BTP
                 |
          Cloud Foundry
                 |
          Node.js Runtime
                 |
          SAP CAP Application
                 |
          Employee Service
             (OData V4)
                 |
          CDS Service Layer
                 |
          Database Layer
                 |
          SAP HANA Cloud
                 |
       Application HDI Container
                 |
          Database Synonyms
                 |
       Cross-Container Access
                 |
        Central HDI Container
                 |
          Existing Database
          Views and Objects
```

### Architecture Components

**1. ☁️ Application Layer**

- Node.js-based CAP application.
- Handles application execution and service requests.
- Runs in the SAP BTP Cloud Foundry environment.

**2. 🔗 Service Layer**

- Defined using CDS service definitions.
- Exposes Employee-related data through OData V4.
- Provides an API endpoint for accessing application data.

**3. 🗄️ Database Layer**

- Uses SAP HANA Cloud.
- Uses HDI containers for database management.
- Supports access to existing database objects through synonyms.

**4. 🔐 Cross-Container Communication**

- Connects the application HDI container with an existing central HDI container.
- Uses database synonyms to reference external database views.
- Uses database roles and grants to control access.

## 🗂️ Data Model

The project contains two main entities:

### 1. 👤 Employee Entity

Entity: `emp.app.EMPLOYEE`

The Employee entity represents employee information.

| Field | Description |
|---|---|
| ID | Unique employee identifier |
| Name | Employee name |
| EMAIL_ID | Employee email address |
| DEPARTMENT | Employee department reference |

The entity uses CAP-managed fields through the `cuid` and `managed` aspects.

### 2. 🏢 Department Entity

Entity: `emp.app.DEPARTMENT`

The Department entity represents department information.

| Field | Description |
|---|---|
| ID | Unique department identifier |
| NAME | Department name |

The entity uses the CAP `cuid` aspect for identifier management.

## 📁 Project Structure

```text
btp_emp/
│
├── app/
│
├── db/
│   ├── employee-dbmodel.cds
│   └── src/
│       └── synonyms/
│
├── srv/
│   └── employee-service.cds
│
├── mta.yaml
├── package.json
├── package-lock.json
├── .cdsrc.json
├── .gitignore
│
└── README.md
```

### Directory Description

- `app/` – Application-related resources.
- `db/` – Database models and database artifacts.
- `db/employee-dbmodel.cds` – Defines Employee and Department entities.
- `db/src/synonyms/` – Contains database synonym definitions.
- `srv/` – Service definitions and backend service logic.
- `srv/employee-service.cds` – Defines and exposes Employee-related services.
- `mta.yaml` – Defines the Multi-Target Application deployment configuration.
- `package.json` – Contains project metadata, dependencies and scripts.

## 🔗 OData Service

The project exposes an Employee Service using OData V4.

**Service Definition:**

`EmployeeService`

**OData Endpoint:**

```text
/odata/v4/employee
```

The service exposes the Employee and Department data model through CAP-generated service entities.

## 🗄️ SAP HANA Cloud Integration

One of the important aspects of this project is its integration with SAP HANA Cloud.

The application uses HDI containers to manage database artifacts and demonstrates how an application can access existing database objects stored in another HDI container.

### 🔐 Cross-Container Access Implementation

The following components were configured:

1. **Central HDI Container:** An existing HDI container named `hdi_BTP_DB_EMPLOYEE`.
2. **Application HDI Container:** The database container associated with the `btp_emp` application.
3. **Database Synonym:** Configured a synonym named `EMP_APP_CENTRALEMPLOYEES` to reference an existing database view.
4. **Database Object:** The synonym references `BTP_V.V_EMPLOYESS` in the `BTP_DB_EMPLOYEE` schema.
5. **Database Roles:** Worked with the following roles:
   - `BTP_DB_EMPLOYEE::write#` – Object-owner privileges.
   - `BTP_DB_EMPLOYEE::write` – Application-user privileges.
6. **Service Integration:** Used the database object through the CAP persistence model and exposed the relevant data through `EmployeeService.cds`.

This implementation demonstrates how SAP BTP applications can securely reuse existing database objects without directly duplicating the underlying data.

## 🚀 Deployment

The application was configured for deployment to SAP BTP Cloud Foundry using the Multi-Target Application approach.

### Deployment Components

The MTA configuration includes:

| Component | Description |
|---|---|
| `btp_emp-srv` | Node.js CAP application |
| `btp_emp-db-deployer` | HDI database deployment module |
| `btp_emp-db` | HDI container resource |
| `hdi_BTP_DB_EMPLOYEE` | Existing central HDI service |

### Build and Deployment Commands

**Build the MTA Archive:**

```bash
mbt build
```

**Deploy the Generated Archive:**

```bash
cf deploy mta_archives/btp_emp_1.0.1.mtar
```

The project was configured for deployment in the SAP BTP Cloud Foundry environment.

## ⚙️ Local Development Setup

### Prerequisites

- Node.js
- npm
- SAP Cloud Application Programming Model (CAP)
- SAP Business Application Studio or Visual Studio Code
- SAP HANA Cloud (for HANA integration)
- Cloud Foundry CLI (for deployment)
- MBT Build Tool (for MTA packaging)

### 1. 📥 Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/btp_emp.git
```

### 2. 📂 Navigate to the Project

```bash
cd btp_emp
```

### 3. 📦 Install Dependencies

```bash
npm install
```

### 4. ▶️ Start the CAP Application

```bash
cds watch --with-mocks --in-memory
```

The local CAP server will start on:

```text
http://localhost:4004
```

### 5. 🌐 Access the OData Service

```text
http://localhost:4004/odata/v4/employee
```

**Note:** The local in-memory setup is intended for development and testing. HANA-specific cross-container functionality requires the appropriate SAP HANA Cloud and HDI service bindings and configuration.

## 🎯 Learning Outcomes

Through this project, I gained practical experience in:

- Understanding SAP BTP application architecture.
- Developing backend applications using SAP CAP and Node.js.
- Creating data models using CDS.
- Exposing business entities through OData V4.
- Understanding SAP HANA Cloud integration.
- Working with HDI containers and database artifacts.
- Implementing cross-container database access.
- Configuring synonyms, roles and database privileges.
- Understanding MTA application architecture.
- Building and deploying applications on SAP BTP Cloud Foundry.

## 🔮 Future Enhancements

The following improvements can be considered for future development:

- 🎨 Implement a Fiori Elements user interface.
- 📝 Add complete employee CRUD operations and validation.
- 🔐 Implement role-based authentication and authorization.
- 🔍 Enhance employee and department management functionality.
- 📊 Add advanced filtering, searching and pagination.
- ☁️ Integrate additional SAP BTP services.

## 📊 Project Status

**Development:** SAP CAP backend and cross-container integration implementation.

The MTA archive has been built and deployment has been attempted. Full database deployment and end-to-end persistence verification remain areas for further validation.

## 👨‍💻 Author

**Tohid Mulla**

Final-Year B.Tech Computer Science and Engineering Student

**Currently Learning:** SAP BTP | SAP CAP | CDS | OData | SAP HANA Cloud

- 🐙 **GitHub:** [https://github.com/Tohid4747](https://github.com/Tohid4747)
- 💼 **LinkedIn:** [https://www.linkedin.com/in/tohidmulla](https://www.linkedin.com/in/tohidmulla)

---

⭐ If you find this project interesting, feel free to explore the repository and connect with me!

*This project is part of my learning journey in SAP Business Technology Platform, focusing on CAP-based enterprise application development and SAP HANA Cloud integration.*
