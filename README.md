# CareerConnect – Job & Internship Portal

**CareerConnect** is a PHP and MariaDB-based web application designed to connect students and job seekers with recruiters. It provides a platform to explore job opportunities, apply for internships and jobs, upload resumes, and track application status.

## 🚀 Features

### 👨‍🎓 Student / Job Seeker
- Create an account and securely log in.
- Browse available jobs and internships.
- Search opportunities by job title, company, location, and skills.
- Filter opportunities by job type.
- Apply for jobs and internships.
- Upload resumes in PDF, DOC, and DOCX formats (maximum 3 MB).
- Add an optional cover note.
- Track application status through a personal dashboard.

### 🏢 Recruiter
- Register and log in as a recruiter.
- Post job and internship opportunities.
- Provide company, location, salary, skills, and job description.
- View posted job listings.
- View applicants and download their resumes.
- Update application statuses.

### 🔐 Security Features
- Password hashing using PHP password hashing functions.
- Prepared SQL statements using PDO.
- Role-based access for students and recruiters.
- Session-based authentication.
- HTML output escaping.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| PHP | Backend development |
| MariaDB / MySQL | Database management |
| HTML5 | Web page structure |
| CSS3 | Styling and responsive layout |
| PDO | Database connectivity |
| XAMPP | Local development environment |

## 📂 Project Structure

```text
CareerConnect/
│
├── assets/
│   └── style.css
│
├── uploads/
│   ├── .htaccess
│   └── README.txt
│
├── index.php
├── register.php
├── login.php
├── logout.php
├── dashboard.php
├── jobs.php
├── post-job.php
├── apply.php
├── update-status.php
├── download-resume.php
├── db.php
├── header.php
├── footer.php
├── setup.sql
└── README.md
```

## ⚙️ Installation & Setup

### 1. Install XAMPP

Download and install XAMPP:

https://www.apachefriends.org/

### 2. Move the Project

Extract the project and place the `CareerConnect` folder inside:

```text
C:\xampp\htdocs\
```

### 3. Start XAMPP

Open the XAMPP Control Panel and start:

- Apache
- MySQL

### 4. Create the Database

1. Open phpMyAdmin:

   http://localhost/phpmyadmin/

2. Select the SQL tab.
3. Open the project's `setup.sql` file.
4. Copy and execute the SQL commands.

This creates the `careerconnect_db` database and its required tables.

### 5. Configure Database Connection

Open `db.php` and verify your database configuration:

```php
const DB_HOST = '127.0.0.1';
const DB_PORT = '3307';
const DB_NAME = 'careerconnect_db';
const DB_USER = 'root';
const DB_PASS = '';
```

Change the database port if your MySQL server uses a different port.

### 6. Run the Application

Open your browser and visit:

http://localhost/CareerConnect/

You can now register as a student or recruiter and explore the application.

## 🗄️ Database Structure

The application uses three main database tables:

- **users:** Stores student and recruiter account information.
- **jobs:** Stores job and internship listings.
- **applications:** Stores student applications, resume filenames, cover notes, and application statuses.

## 🔄 Application Workflow

1. Students and recruiters register for accounts.
2. Recruiters publish job and internship opportunities.
3. Students browse and search available opportunities.
4. Students submit applications with their resumes.
5. Recruiters review applicants and download resumes.
6. Recruiters update application statuses.
7. Students track their application progress through their dashboard.

## 🔮 Future Enhancements

- Email notifications for application updates.
- Advanced job recommendation system.
- Student profile management.
- Recruiter verification.
- Improved security and deployment support.

## ⚠️ Security Notice

This project is intended for local development and demonstration. Additional production security measures, including CSRF protection, HTTPS, upload malware scanning, and stronger deployment configuration, should be implemented before public deployment.

## 👩‍💻 Author

**Afreen Shaik**

GitHub: https://github.com/Afreenshaik07

---

⭐ If you find this project interesting, feel free to explore the repository and share your feedback!
