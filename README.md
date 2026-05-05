# 📚 Lumina Library - Modern Library Management System

A sophisticated, full-featured library management system built with Java Server Pages (JSP) and MySQL. Lumina Library provides a seamless platform for managing books, tracking borrowing history, and streamlining library operations with an elegant, modern user interface.

## ✨ Features

### 🔐 User Authentication & Management
- **User Registration**: Create new user accounts with email and password
- **User Login**: Secure authentication system with session management
- **Role-Based Access Control**: Two user roles
  - **Admin**: Full access to inventory, user management, and analytics
  - **Student**: Access to browse books and manage borrowed items
- **Session Management**: Secure session tracking with automatic login redirects

### 📖 Book Management
- **Inventory Management**: Add, view, and manage book collection
- **Book Details**: Store comprehensive book information
  - Title, Author, ISBN (unique identifier)
  - Genre classification
  - Real-time availability status
- **Book Status Tracking**: Mark books as "Available" or "Issued"
- **Search Functionality**: Search for books by title, author, or ISBN

### 🔄 Book Borrowing System
- **Issue Books**: Students can borrow books from the inventory
- **Return Books**: Track book returns and update inventory
- **Borrowing History**: Monitor issued books with timestamps
- **Issue Tracking**: Track issue dates and pending returns

### 📊 Dashboard & Analytics
- **Admin Dashboard**: 
  - Real-time statistics on total books, issued books, and registered users
  - System overview and analytics
- **User Dashboard**: Personal borrowing history and book management

### 🎨 Modern User Interface
- **Glassmorphism Design**: Contemporary frosted-glass effect UI components
- **Responsive Layout**: Optimized for desktop and mobile devices
- **Font Awesome Icons**: Beautiful icon integration throughout the application
- **Custom Styling**: Premium gradient backgrounds and smooth animations
- **Dark Theme**: Modern dark mode interface with carefully chosen color palette

## 🏗️ Project Structure

```
project_mini/
├── index.jsp              # Landing page and homepage
├── login.jsp              # User login page
├── register.jsp           # User registration page
├── logout.jsp             # User logout handler
├── dashboard.jsp          # Admin/User dashboard with statistics
├── inventory.jsp          # Book inventory management
├── search.jsp             # Book search functionality
├── mybooks.jsp            # User's borrowed books management
├── users.jsp              # User management (admin only)
├── style.css              # Global styling and design system
├── schema.sql             # Database schema and initialization
└── README.md              # This file
```

## 🗄️ Database Schema

### Tables

#### **users** Table
Stores user account information and credentials
```
- id (INT, PRIMARY KEY, AUTO_INCREMENT)
- full_name (VARCHAR 100)
- email (VARCHAR 100, UNIQUE)
- password (VARCHAR 255)
- role (ENUM: 'admin', 'student') - Default: 'student'
```

#### **books** Table
Stores book inventory details
```
- id (INT, PRIMARY KEY, AUTO_INCREMENT)
- title (VARCHAR 255)
- author (VARCHAR 100)
- isbn (VARCHAR 20, UNIQUE)
- genre (VARCHAR 50)
- status (ENUM: 'available', 'issued') - Default: 'available'
```

#### **issued_books** Table
Tracks borrowing and return history
```
- id (INT, PRIMARY KEY, AUTO_INCREMENT)
- user_id (INT, FOREIGN KEY -> users.id)
- book_id (INT, FOREIGN KEY -> books.id)
- issue_date (TIMESTAMP, DEFAULT: CURRENT_TIMESTAMP)
- return_date (TIMESTAMP, NULLABLE)
```

### Default Data
The schema includes pre-populated data:
- **Default Admin Account**: 
  - Email: `admin@library.com`
  - Password: `admin123`
- **Sample Books** (3 classic titles for testing):
  - The Great Gatsby by F. Scott Fitzgerald
  - 1984 by George Orwell
  - The Hobbit by J.R.R. Tolkien

## 🚀 Getting Started

### Prerequisites
- Apache Tomcat 11.0+
- MySQL Server 5.7+
- Java Development Kit (JDK) 8+
- MySQL JDBC Driver (`mysql-connector-java`)

### Installation Steps

1. **Clone or Download the Project**
   ```bash
   cd /path/to/Tomcat/webapps
   # Place the project files in the project_mini directory
   ```

2. **Set Up the Database**
   ```bash
   mysql -u root -p < schema.sql
   ```
   - This creates the `library_db` database
   - Initializes all tables with proper relationships
   - Inserts default admin account and sample books

3. **Configure Database Connection**
   - Ensure MySQL is running on `localhost:3306`
   - Default credentials in code: `root` / `Urus@0657`
   - ⚠️ **Important**: Update these credentials for production use

4. **Deploy on Tomcat**
   - Copy the project files to `$TOMCAT_HOME/webapps/project_mini/`
   - Start Tomcat: `catalina.sh run` (Linux/Mac) or `catalina.bat run` (Windows)
   - Access the application at: `http://localhost:8080/project_mini/`

## 📱 User Guide

### For New Users
1. Visit the landing page (`index.jsp`)
2. Click "Register" to create a new account
3. Enter full name, email, and password
4. Your account will be created with "student" role
5. Log in with your credentials

### For Students
1. **Browse Books**: 
   - Use the search functionality to find books
   - View available books in the inventory
2. **Borrow Books**: 
   - Select a book and click "Issue/Borrow"
   - The book status updates to "issued"
3. **View My Books**: 
   - Check your borrowing history in "My Books" page
   - See issue dates and book details
4. **Return Books**: 
   - Click the "Return" button next to any borrowed book
   - The book becomes available for other users

### For Admins
1. **Dashboard**: View system statistics and analytics
2. **Inventory Management**: 
   - Add new books to the collection
   - Manage book details and availability
3. **User Management**: 
   - View all registered users
   - Manage user roles and accounts
4. **Reports**: Monitor borrowing patterns and library usage

## 🛠️ Technical Stack

- **Frontend**: HTML5, CSS3 (Custom Glassmorphism Design), Font Awesome Icons
- **Backend**: Java Server Pages (JSP)
- **Database**: MySQL
- **Server**: Apache Tomcat
- **Authentication**: Session-based (Server-side)
- **Design Patterns**: MVC (Model-View-Controller implied)

## 🎨 Design Highlights

### Color Scheme
- **Primary Color**: Indigo (#6366f1)
- **Background**: Dark slate (#0f172a)
- **Accent**: Purple gradients (#a855f7)
- **Text**: Light slate (#f8fafc)
- **Muted**: Steel (#94a3b8)

### UI Components
- Glass-effect cards with backdrop blur
- Smooth animations and transitions
- Responsive navigation bars
- Modern form inputs with validation
- Interactive buttons with hover effects
- Premium shadow effects for depth

## 🔒 Security Considerations

### Current Implementation
- ✅ Session-based authentication
- ✅ Role-based access control
- ✅ SQL connection with proper parameters
- ✅ Foreign key constraints for data integrity

### Recommended Enhancements for Production
- 🔐 Implement password hashing (bcrypt/argon2) instead of plain text
- 🔐 Add HTTPS/SSL encryption
- 🔐 Implement CSRF token validation
- 🔐 Add input validation and sanitization
- 🔐 Use prepared statements throughout (already done for some queries)
- 🔐 Implement rate limiting for login attempts
- 🔐 Add audit logging for admin actions
- 🔐 Use environment variables for database credentials

## 🐛 Known Issues & Limitations

- Database credentials are hardcoded in JSP files (security risk)
- No password hashing mechanism (plain text storage)
- Limited error handling and user-friendly error messages
- No email verification for new registrations
- No password reset functionality

## 📈 Future Enhancements

- 📧 Email notifications for book issues/returns
- 📱 Mobile app version
- 🔍 Advanced search filters (date range, availability, etc.)
- 📊 Enhanced analytics and reporting dashboard
- 🔐 Two-factor authentication
- 💬 User ratings and reviews for books
- 📖 Book recommendations engine
- 🎫 Reservation system for unavailable books
- 📚 Ebook support and digital lending

## 🤝 Contributing

To contribute to this project:
1. Create a feature branch
2. Make your changes
3. Test thoroughly
4. Submit a pull request with detailed description

## 📄 License

This project is provided as-is for educational and learning purposes.

## 👨‍💻 Support & Contact

For issues, questions, or suggestions regarding the Lumina Library system, please document them in the project repository or contact the development team.

---

**Version**: 1.0  
**Platform**: Apache Tomcat 11.0+  
**Database**: MySQL 5.7+
