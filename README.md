# Job Portal Web Application

A Java-based job portal web application built with JSP, Servlets, and MySQL.

## Features

- **User Registration**: Users can register with username, email, and password
- **Job Posting**: Post new job opportunities with title, description, company, and location
- **Job Browsing**: View all available jobs with details
- **Job Application**: Apply to jobs with name, email, and resume
- **Admin Dashboard**: View all job applications

## Technology Stack

- **Backend**: Java Servlets, JSP
- **Database**: MySQL 8.0+
- **Server**: Apache Tomcat 9.0
- **JDBC Driver**: MySQL Connector/J 9.4.0

## Project Structure

```
Jobready/
├── src/main/
│   ├── java/com/jobportal/
│   │   ├── servlet/
│   │   │   ├── AddJobServlet.java
│   │   │   └── ApplyJobServlet.java
│   │   └── util/
│   │       └── DBConnection.java
│   └── webapp/
│       ├── WEB-INF/
│       │   ├── lib/
│       │   │   └── mysql-connector-j-9.4.0.jar
│       │   └── web.xml
│       ├── index.jsp
│       ├── addjob.jsp
│       ├── jobs.jsp
│       ├── admin.jsp
│       └── error.jsp
├── build/classes/
└── database_schema.sql
```

## Setup Instructions

### 1. Database Setup

1. Make sure MySQL is installed and running
2. Open MySQL Workbench or command line
3. Execute the `database_schema.sql` file:
   ```sql
   source database_schema.sql
   ```
   OR manually run:
   ```bash
   mysql -u root -p < database_schema.sql
   ```

### 2. Database Configuration

Update the database credentials in `DBConnection.java` if needed:
- **Current settings**: 
  - URL: `jdbc:mysql://localhost:3306/jobportal`
  - Username: `root`
  - Password: `Divya@2004`

### 3. Eclipse/Tomcat Setup

1. **Import Project**:
   - File → Import → Existing Projects into Workspace
   - Select the `Jobready` folder

2. **Configure Build Path**:
   - Right-click project → Build Path → Configure Build Path
   - Ensure MySQL connector JAR is in the classpath

3. **Add Tomcat Server**:
   - Window → Preferences → Server → Runtime Environments
   - Add Apache Tomcat v9.0

4. **Deploy Application**:
   - Right-click project → Run As → Run on Server
   - Select Tomcat 9.0

### 4. Access the Application

Once deployed, access the application at:
```
http://localhost:8080/Jobready/
```

## Application Pages

- **`index.jsp`**: Home page with user registration and navigation
- **`addjob.jsp`**: Form to post new jobs
- **`jobs.jsp`**: View all jobs and apply to them
- **`admin.jsp`**: Admin dashboard to view all applications
- **`error.jsp`**: Error handling page

## Database Tables

### users
- `user_id` (INT, PRIMARY KEY, AUTO_INCREMENT)
- `username` (VARCHAR(50), UNIQUE)
- `email` (VARCHAR(100), UNIQUE)
- `password` (VARCHAR(255))
- `created_at` (TIMESTAMP)

### jobs
- `job_id` (INT, PRIMARY KEY, AUTO_INCREMENT)
- `title` (VARCHAR(200))
- `description` (TEXT)
- `company` (VARCHAR(100))
- `location` (VARCHAR(100))
- `posted_date` (TIMESTAMP)

### applications
- `app_id` (INT, PRIMARY KEY, AUTO_INCREMENT)
- `job_id` (INT, FOREIGN KEY)
- `applicant_name` (VARCHAR(100))
- `email` (VARCHAR(100))
- `resume` (TEXT)
- `applied_date` (TIMESTAMP)

## Common Issues & Solutions

### 1. ClassNotFoundException: com.mysql.cj.jdbc.Driver
- **Solution**: Ensure `mysql-connector-j-9.4.0.jar` is in `WEB-INF/lib/` folder

### 2. SQLException: Access denied for user
- **Solution**: Update database credentials in `DBConnection.java`

### 3. HTTP 404 Error
- **Solution**: Check that `web.xml` exists in `WEB-INF/` folder and servlet mappings are correct

### 4. Database connection errors
- **Solution**: 
  - Verify MySQL is running
  - Check database name is `jobportal`
  - Verify credentials in `DBConnection.java`

## Security Notes

⚠️ **Important**: This is a basic implementation for learning purposes. For production use:
- Implement password hashing (BCrypt)
- Add input validation and sanitization
- Use prepared statements (already implemented)
- Implement authentication and session management
- Add CSRF protection
- Use HTTPS

## Future Enhancements

- User login functionality
- Password encryption
- File upload for resumes
- Search and filter jobs
- Email notifications
- User profiles
- Job categories

## License

This project is for educational purposes.
