## 📁 Project Structure

```
Web1/
├── .classpath                                  # Eclipse build configuration
├── .project                                    # Eclipse project metadata  
├── .settings/                                  # Eclipse settings
├── database/
│   └── schema.sql                             # Database schema with sample data
├── src/main/
│   ├── java/
│   │   ├── servlets/
│   │   │   ├── LoginServlet.java             # Authentication
│   │   │   ├── SignupServlet.java            # User registration
│   │   │   ├── AddCourseServlet.java         # Admin course creation
│   │   │   ├── RegisterCourseServlet.java    # Student enrollment
│   │   │   └── LogoutServlet.java            # Session termination
│   │   └── util/
│   │       └── DatabaseConnection.java        # Database singleton
│   └── webapp/
│       ├── WEB-INF/
│       │   ├── web.xml                        # Servlet mappings
│       │   └── lib/
│       │       └── mysql-connector-j-8.0.33.jar
│       ├── index.jsp                          # Landing page
│       ├── login.jsp                          # Login interface
│       ├── signup.jsp                         # Registration page
│       ├── admin_dashboard.jsp                # Admin interface (purple theme)
│       ├── teacher_dashboard.jsp              # Teacher interface (green theme)
│       ├── student_dashboard.jsp              # Student interface (blue theme)
│       └── add_course.jsp                     # Course creation form
```

## 🎯 Project Features

### Requirements Implementation

✅ **R-1**: Three types of users (Admin, Teacher, Student)  
✅ **R-2**: Username/password authentication with session management  
✅ **R-3**: Admin can add courses and assign teachers  
✅ **R-4**: Students can register for courses and view enrolled courses  
✅ **R-5**: Teachers can view assigned courses and enrolled students  

### Technology Stack

- **Backend**: Java Servlets, JSP
- **Database**: MySQL 8.0
- **Frontend**: HTML5, CSS3, Bootstrap 5, Bootstrap Icons
- **Server**: Apache Tomcat 9.0
- **IDE**: Eclipse (Java EE Edition)

## 📁 Project Structure

```
CourseManagementSystem/
├── .classpath                                  # Eclipse build configuration
├── .project                                    # Eclipse project metadata
├── .settings/                                  # Eclipse settings
├── database/
│   └── schema.sql                             # Database schema with sample data
├── src/main/
│   ├── java/
│   │   ├── servlets/
│   │   │   ├── LoginServlet.java             # Authentication
│   │   │   ├── SignupServlet.java            # User registration
│   │   │   ├── AddCourseServlet.java         # Admin course creation
│   │   │   ├── RegisterCourseServlet.java    # Student enrollment
│   │   │   └── LogoutServlet.java            # Session termination
│   │   └── util/
│   │       └── DatabaseConnection.java        # Database singleton
│   └── webapp/
│       ├── WEB-INF/
│       │   ├── web.xml                        # Servlet mappings
│       │   └── lib/
│       │       └── mysql-connector-j-8.0.33.jar
│       ├── index.jsp                          # Landing page
│       ├── login.jsp                          # Login interface
│       ├── signup.jsp                         # Registration page
│       ├── admin_dashboard.jsp                # Admin interface (purple theme)
│       ├── teacher_dashboard.jsp              # Teacher interface (green theme)
│       ├── student_dashboard.jsp              # Student interface (blue theme)
│       └── add_course.jsp                     # Course creation form
```

## 🚀 Setup Instructions for Eclipse

### Prerequisites

- **Eclipse IDE** for Java EE Developers (2020-03 or later)
- **Apache Tomcat 9.0** installed
- **MySQL 8.0** or **MariaDB 10.x** installed and running
- **Java JDK 11** or higher

### Step 1: Import Project into Eclipse

1. Open Eclipse
2. The project is already in your workspace: **Web1**
3. If not visible, go to **File → Import → General → Existing Projects into Workspace**
4. Click **Browse** and select `/home/marfi/Desktop/WebProject1/Web1`
5. Click **Finish**

### Step 2: Configure Tomcat 9 Server

1. Go to **Window → Preferences → Server → Runtime Environments**
2. Click **Add**
3. Select **Apache Tomcat v9.0**
4. Browse to your Tomcat installation directory
5. Click **Finish** then **Apply and Close**

### Step 3: Database Setup

The database `course_management_db` should already be created. To verify:

```bash
mysql -u root -e "USE course_management_db; SHOW TABLES;"
```

If you need to recreate it:

```bash
cd /home/marfi/Desktop/WebProject1/Web1
mysql -u root < database/schema.sql
```

### Step 4: Deploy and Run

1. In Eclipse, go to **Servers** view (Window → Show View → Servers)
2. Right-click in Servers view → **New → Server**
3. Select **Tomcat v9.0 Server**
4. Add `CourseManagementSystem` to configured projects
5. Click **Finish**
6. Right-click on the server → **Start**
7. Or right-click project → **Run As → Run on Server**

### Step 5: Access the Application

Open your browser and navigate to:

```
http://localhost:8080/Web1/
```

## 👤 Demo Login Credentials

| Role | Username | Password |
|------|----------|----------|
| **Admin** | admin | admin123 |
| **Teacher** | john.smith | teacher123 |
| **Teacher** | sarah.johnson | teacher123 |
| **Student** | alice.cooper | student123 |
| **Student** | bob.wilson | student123 |

## 📊 Database Schema

```mermaid
erDiagram
    USERS {
        int id PK
        string name
        string email
        string username
        string password
        string user_type
        timestamp created_at
    }

    COURSES {
        int id PK
        string course_name
        string course_code
        string description
        int teacher_id FK
        timestamp created_at
    }

    REGISTRATIONS {
        int id PK
        int student_id FK
        int course_id FK
        timestamp registration_date
    }

    USERS ||--o{ COURSES : "creates (admin) / teaches (teacher)"
    USERS ||--o{ REGISTRATIONS : "makes (student)"
    COURSES ||--o{ REGISTRATIONS : "has"
```

### Table Descriptions
- **USERS**: Stores all user information (Admin, Teacher, Student).
- **COURSES**: Stores course details and the assigned teacher.
- **REGISTRATIONS**: Tracks which students are enrolled in which courses.

## 🎨 User Interfaces

### Login Page
- Modern gradient design (purple theme)
- Form validation
- Demo credentials displayed
- Link to signup page

### Admin Dashboard (Purple Gradient)
- Statistics cards: Total Courses, Teachers, Students
- Course management table with assigned teachers
- Add new course button
- View all courses with details

### Teacher Dashboard (Green Gradient)
- Displays all assigned courses
- Expandable student lists per course
- Student details: name, email, registration date
- Empty state for unassigned teachers

### Student Dashboard (Blue Gradient)
- **My Registered Courses**: Shows enrolled courses with teacher info
- **Available Courses**: Browse and register for new courses
- One-click course registration
- Success/error message feedback

### Add Course Page
- Admin-only access
- Form fields: course code, name, description
- Teacher assignment dropdown (populated from database)
- Input validation

## 🛠️ Troubleshooting

### Error: "Database connection failed"
- Verify MySQL is running: `sudo systemctl status mysql`
- Check credentials in `src/main/java/util/DatabaseConnection.java`
- Ensure database exists: `mysql -u root -e "SHOW DATABASES;"`

### Error: 404 Not Found
- Ensure Tomcat server is running
- Check URL: `http://localhost:8080/Web1/`
- Right-click server in Eclipse → Clean
- Right-click project → Clean and Build

### Error: JSP compilation errors
- Right-click project → Refresh (F5)
- Project → Clean → Clean all projects
- Restart Tomcat server

### Error: Cannot import project
- Ensure all Eclipse configuration files exist (.project, .classpath)
- Check Java JDK is configured in Eclipse preferences
- Verify Dynamic Web Module facet is installed

## 📝 Development Notes

- **Database Connection**: Configured for passwordless MySQL root access (development only)
- **Passwords**: Stored in plain text for demonstration (use BCrypt for production)
- **Session Timeout**: 30 minutes (configured in web.xml)
- **Context Root**: `/Web1`

## 🎓 Usage Scenarios

### As Admin
1. Login with admin credentials
2. View system statistics
3. Click "Add New Course"
4. Fill in course details and assign a teacher
5. Course appears in the management table

### As Teacher
1. Login with teacher credentials
2. View assigned courses
3. Click "View Enrolled Students" to expand student list
4. See student names, emails, and registration dates

### As Student
1. Login with student credentials
2. View registered courses in top section
3. Browse available courses in bottom section
4. Click "Register" to enroll in a course
5. Course moves to registered section

## 🔒 Security Features

- Session-based authentication
- Role-based access control (RBAC)
- SQL injection prevention (PreparedStatements)
- Session validation on all protected pages
- Automatic logout functionality

## 🌟 Design Highlights

- Modern gradient themes for each user role
- Responsive Bootstrap 5 layout
- Interactive hover effects and animations
- Card-based design patterns
- Color-coded badges and icons
- Empty states for better UX

---

**Author**: Created from GitHub reference repository  
**Date**: December 2025  
**Version**: 1.0

For issues or questions, refer to the implementation plan or contact your instructor.
