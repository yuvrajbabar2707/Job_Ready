# Running JobReady in VS Code

## Prerequisites

1. **Install VS Code Extensions:**
   - Extension Pack for Java (by Microsoft)
   - Tomcat for Java (by Wei Shen)
   - Community Server Connectors (by Red Hat)

## Setup Steps

### Method 1: Using Tomcat Extension (Easiest)

1. **Install Tomcat Extension:**
   - Open VS Code
   - Press `Ctrl+Shift+X`
   - Search for "Tomcat for Java"
   - Install it

2. **Add Tomcat Server:**
   - Press `Ctrl+Shift+P`
   - Type "Tomcat: Add Tomcat Server"
   - Select your Tomcat installation folder (e.g., `C:\Program Files\Apache Software Foundation\Tomcat 9.0`)

3. **Deploy Project:**
   - Right-click on `Jobready` folder in Explorer
   - Select "Run on Tomcat Server"
   - OR press `Ctrl+Shift+P` → "Tomcat: Run War Package"

4. **Access Application:**
   - Open browser: `http://localhost:8080/Jobready/`

---

### Method 2: Simple HTTP Server (For Quick Testing)

If you just want to see the pages without servlets:

1. **Install Live Server Extension:**
   - Press `Ctrl+Shift+X`
   - Search for "Live Server"
   - Install it

2. **Run:**
   - Right-click `index.jsp` in `src/main/webapp/`
   - Select "Open with Live Server"
   - **Note:** Servlets won't work, but you can see the UI

---

### Method 3: Manual Deployment

1. **Build the project:**
   ```bash
   # In VS Code terminal
   javac -d build/classes -cp "src/main/webapp/WEB-INF/lib/*" src/main/java/com/jobportal/**/*.java
   ```

2. **Copy to Tomcat:**
   - Copy entire `Jobready` folder to Tomcat's `webapps` directory
   - Start Tomcat manually

3. **Access:**
   - `http://localhost:8080/Jobready/`

---

## Quick Start (Recommended)

**Easiest way to run:**

1. Open VS Code
2. File → Open Folder → Select `Jobready` folder
3. Install "Tomcat for Java" extension
4. Press `F1` → Type "Tomcat: Add Tomcat Server"
5. Add your Tomcat installation
6. Right-click project → "Run on Tomcat Server"

---

## Troubleshooting

### Port Already in Use
- Change port in Tomcat's `server.xml`
- Or stop Eclipse Tomcat first

### MySQL Connection Error
- Make sure MySQL is running
- Check credentials in `DBConnection.java`

### Extensions Not Working
- Reload VS Code: `Ctrl+Shift+P` → "Reload Window"
- Check Java is installed: `java -version` in terminal

---

## Your Project Structure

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
│       ├── index.jsp (Home page)
│       ├── jobs.jsp (Browse jobs)
│       ├── addjob.jsp (Post job)
│       ├── admin.jsp (Dashboard)
│       ├── about.jsp (About us)
│       ├── contact.jsp (Contact)
│       ├── profile.jsp (User profile)
│       ├── companies.jsp (Companies)
│       ├── faq.jsp (FAQ)
│       └── error.jsp (Error page)
└── build/classes/
```

---

## Pages Available

1. **Home:** `http://localhost:8080/Jobready/`
2. **Browse Jobs:** `http://localhost:8080/Jobready/jobs.jsp`
3. **Post Job:** `http://localhost:8080/Jobready/addjob.jsp`
4. **Admin Dashboard:** `http://localhost:8080/Jobready/admin.jsp`
5. **About Us:** `http://localhost:8080/Jobready/about.jsp`
6. **Contact:** `http://localhost:8080/Jobready/contact.jsp`
7. **Profile:** `http://localhost:8080/Jobready/profile.jsp`
8. **Companies:** `http://localhost:8080/Jobready/companies.jsp`
9. **FAQ:** `http://localhost:8080/Jobready/faq.jsp`

---

## Database

Make sure MySQL is running with:
- Database: `jobportal`
- Username: `root`
- Password: `Divya@2004`

Run `database_schema.sql` if not already done.

---

## Support

If you encounter issues:
1. Check VS Code terminal for errors
2. Verify Tomcat is installed correctly
3. Make sure MySQL is running
4. Check that port 8080 is free
