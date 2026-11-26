# ⚕ MediCare — Modern Hospital Appointment Booking System

A complete, production-ready, enterprise-grade **Hospital Appointment Booking System** built with **Java (JDK 17/21)**, **JDBC**, **MySQL**, **Java Swing (Modern FlatLaf UI)**, and **JavaMail API**, designed strictly according to **Object-Oriented Programming (OOP)** principles, **MVC Architecture**, and the **DAO Pattern**.

---

## 🌟 Key Features

### 1. 🔐 Authentication & Role-Based Access Control (RBAC)
- Secure authentication engine using **SHA-256 password hashing**.
- Three distinct user roles:
  - **Admin**: Full hospital administration, doctor/patient management, claims processing, and executive analytics.
  - **Doctor**: Office hours availability scheduling, incoming request approval/rejection, clinical consultation notes, and patient reviews.
  - **Patient**: Specialist discovery, real-time slot booking, simulated online payment gateway, cancellation & refund tracking, and verified reviews.
- Role-specific dynamic dashboards with real-time stats and sidebar navigation.
- 1-Click Demo quick-fill buttons for instant testing.

### 2. 📅 Appointment Scheduling & Double-Booking Prevention
- Interactive **TimeSlotPicker** component dynamically calculates slots based on doctor office hours (`start_time`, `end_time`, `slot_duration_minutes`).
- **Zero Double-Booking Guarantee**: Real-time SQL checks ensure no overlapping appointments can be booked for any active slot.
- Full appointment lifecycle tracking:
  - `PENDING` ➔ `APPROVED` ➔ `COMPLETED`
  - Or `CANCELLED` / `REJECTED`

### 3. 💳 Simulated Online Payment Gateway
- Simulated payments integrated directly into the booking flow.
- Supports 4 payment channels:
  - **UPI / QR Code**: Enter VPA address (e.g. `patient@okhdfcbank`)
  - **Debit Card**: Card Number, Expiry, CVV, Cardholder Name
  - **Credit Card**: Card Number, Expiry, CVV
  - **Net Banking**: Bank dropdown (HDFC, SBI, ICICI, Axis, Chase, etc.)
- Automatic unique Transaction ID generation (`TXN-YYYYMMDD-XXXXXX`).
- Real-time transaction history and hospital revenue tracking.

### 4. 🔄 Automated 24-Hour Refund Management Policy
- **Hospital/Doctor Cancellation**: Automatically eligible for **100% Full Refund**.
- **Patient Cancellation >= 24 Hours before appointment**: Eligible for **100% Full Refund**.
- **Patient Cancellation < 24 Hours before appointment**: Eligible for **50% Partial Refund**.
- Automatically generates unique Refund IDs (`REF-YYYYMMDD-XXXX`).
- Admin Refund Claims portal to review, approve (marks payment as refunded/partially refunded), or reject claims.

### 5. ⭐ Doctor Ratings & Verified Patient Reviews
- Verified patients can rate their doctor from **1 to 5 Stars** with written feedback upon consultation completion.
- Interactive **StarRatingBar** Swing component with hover and click support.
- Automatic mathematical recalculation of doctor average ratings and review counts stored in normalized database.
- Comprehensive doctor profile directory with patient reviews modal.

### 6. 📧 Automated JavaMail Notification System
Dispatches automated, asynchronous email notifications (without blocking the UI thread) for:
- Appointment Booking Confirmation & Receipt
- Appointment Approval & Doctor Clinical Instructions
- Appointment Rejection & Full Refund Initiation
- Appointment Cancellation & Refund Status
- Online Payment Receipt with Transaction Reference
- Refund Approval & Payout Confirmation
- Appointment Reminders
*(Includes built-in development simulation mode to preview notifications offline without live SMTP credentials).*

### 7. 🎨 Modern Hospital-Themed Java Swing UI
- Beautiful **FlatLaf** light theme with hospital teal color palette (`#0D9488`, `#0F766E`, `#F0FDFA`).
- Custom rounded cards, status pill badges, zebra-striped tables, and live clock.
- Responsive sidebar navigation with active view highlight.

---

## 🗄️ Database Architecture (MySQL)

The system is designed with a fully normalized relational schema (`hospital_db`):

| Table Name | Description | Key Constraints |
| :--- | :--- | :--- |
| `users` | Core identity & credentials | Unique `username`, Unique `email`, `role` enum |
| `specializations` | Medical specialties (Cardiology, Pediatrics, etc.) | Unique `name` |
| `doctors` | Professional details, fees, office hours, rating | FK to `users` (Cascade), FK to `specializations` |
| `patients` | Demographics, emergency contact, medical history | FK to `users` (Cascade) |
| `appointments` | Booking records, status, schedule, notes | FK to `patients`, FK to `doctors`, Unique slot check |
| `payments` | Transactions, payment channels, amounts | FK to `appointments`, Unique `transaction_id` |
| `refunds` | Refund claims, calculation rules, payout status | FK to `payments`, FK to `appointments`, FK to `users` |
| `reviews` | Star ratings (1-5) and patient feedback | FK to `appointments`, FK to `doctors`, FK to `patients` |
| `activity_logs` | Security audit trail and system events | FK to `users` |

---

## 👥 Pre-Configured Demo Credentials

The database script automatically seeds test accounts across all roles:

| Role | Username | Password | Full Name / Description |
| :--- | :--- | :--- | :--- |
| **Admin** | `admin` | `Admin@123` | System Administrator |
| **Doctor** | `dr.smith` | `Doctor@123` | Dr. Robert Smith, MD (Cardiology) |
| **Doctor** | `dr.sarah` | `Doctor@123` | Dr. Sarah Connor, MD (Pediatrics) |
| **Doctor** | `dr.john` | `Doctor@123` | Dr. John Watson, MD (Neurology) |
| **Doctor** | `dr.emily` | `Doctor@123` | Dr. Emily Blunt, MD (Dermatology) |
| **Patient** | `patient1` | `Patient@123` | Alice Johnson |
| **Patient** | `patient2` | `Patient@123` | Bob Williams |

*(In the Login screen, click any of the **One-Click Demo** buttons to instantly fill credentials).*

---

## 📂 Project Directory Structure

```
hosplital appointment booking system/
├── database/
│   └── schema.sql                  # Normalized MySQL DDL & DML seed script
├── lib/
│   ├── mysql-connector-j-8.3.0.jar # MySQL JDBC Driver
│   ├── h2-2.2.224.jar              # Embedded fallback database
│   ├── javax.mail-1.6.2.jar        # JavaMail API
│   ├── activation-1.1.1.jar        # JavaBeans Activation Framework
│   └── flatlaf-3.4.1.jar           # Modern Swing Look & Feel
├── resources/
│   ├── db.properties               # Database connection settings
│   └── mail.properties             # SMTP email server configuration
├── src/
│   └── com/hospital/
│       ├── Main.java               # Application Entry Point
│       ├── TestRunner.java         # Automated System Verification Suite
│       ├── config/
│       │   ├── AppConfig.java
│       │   └── DatabaseConnection.java
│       ├── model/                  # POJOs / Entities & Enums
│       │   ├── User.java, Role.java, Doctor.java, Patient.java
│       │   ├── Specialization.java, Appointment.java, AppointmentStatus.java
│       │   ├── Payment.java, PaymentMethod.java, PaymentStatus.java
│       │   ├── Refund.java, RefundStatus.java, RefundType.java
│       │   ├── Review.java, ActivityLog.java
│       ├── dao/                    # DAO Interfaces
│       ├── dao/impl/               # PreparedStatement JDBC Implementations
│       ├── service/                # Business Logic & Service Layer
│       │   ├── AuthService.java, AppointmentService.java, PaymentService.java
│       │   ├── RefundService.java, DoctorService.java, PatientService.java
│       │   ├── AdminService.java, EmailService.java
│       ├── util/                   # Reusable Utilities
│       │   ├── PasswordUtil.java, ValidationUtil.java, DateTimeUtil.java
│       │   ├── IdGenerator.java, UIConstants.java, UIHelper.java
│       └── view/                   # Modern Swing GUI
│           ├── common/             # BaseDashboard, ModernTable, StatusBadge, StatCard, TimeSlotPicker, StarRatingBar
│           ├── auth/               # LoginFrame, RegisterFrame
│           ├── patient/            # PatientDashboard, BookAppointmentPanel, PaymentDialog, PatientAppointmentsPanel, DoctorDirectoryPanel, WriteReviewDialog, PatientProfilePanel
│           ├── doctor/             # DoctorDashboard, DoctorAppointmentsPanel, DoctorSchedulePanel, DoctorReviewsPanel, DoctorProfilePanel
│           └── admin/              # AdminDashboard, ManageDoctorsPanel, ManagePatientsPanel, AllAppointmentsPanel, PaymentRecordsPanel, ProcessRefundsPanel, ReportsAnalyticsPanel, SystemLogsPanel
├── build.bat                       # One-click build script
├── run.bat                         # One-click launch script
├── setup_mysql.bat                 # MySQL automated schema importer
└── pom.xml                         # Maven build file for IDE integration
```

---

## 🚀 How to Run the Application

### Option A: Quick Launch (Zero-Setup Mode)
The application includes an **Intelligent Auto-Fallback Engine**:
1. It automatically looks for MySQL on `localhost:3306/hospital_db`.
2. If MySQL is already running, it connects to MySQL.
3. If MySQL is not running or not installed on your machine yet, it seamlessly boots into embedded MySQL-compatible mode with full data persistence.
4. **Simply double-click `run.bat` or run in terminal:**
   ```powershell
   .\run.bat
   ```

### Option B: Using MySQL Server
1. Ensure your MySQL server (e.g., MySQL Workbench, XAMPP, or MariaDB) is started.
2. Run `setup_mysql.bat` or import `database/schema.sql` via MySQL Workbench / CLI:
   ```bash
   mysql -u root -p < database/schema.sql
   ```
3. Verify `resources/db.properties` has your MySQL password:
   ```properties
   db.mode=AUTO
   db.mysql.url=jdbc:mysql://localhost:3306/hospital_db?useSSL=false&serverTimezone=UTC
   db.mysql.username=root
   db.mysql.password=your_password
   ```
4. Launch with `run.bat`.

### Option C: Using Maven / IDE (Eclipse, IntelliJ IDEA, VS Code)
- Open the project directory as an existing Maven project.
- Maven will automatically load dependencies from `pom.xml`.
- Run `com.hospital.Main`.

---

## 🧪 Verification & Testing

To execute the automated 7-step test suite verifying database connectivity, authentication, double-booking prevention, 24-hour refund policies, doctor reviews, and analytics KPIs:
```powershell
& "java" -cp "bin;lib/*;resources" com.hospital.TestRunner
```

---

## 📄 License
Open source for educational and healthcare management applications.
