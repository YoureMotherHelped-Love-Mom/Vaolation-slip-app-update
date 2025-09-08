# Student Violation Manager 📱

A comprehensive mobile application for managing student disciplinary records in educational institutions. Built with modern Android development practices and a secure PHP backend.

![Android](https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)
![Kotlin](https://img.shields.io/badge/kotlin-%230095D5.svg?style=for-the-badge&logo=kotlin&logoColor=white)
![PHP](https://img.shields.io/badge/php-%23777BB4.svg?style=for-the-badge&logo=php&logoColor=white)
![MySQL](https://img.shields.io/badge/mysql-%2300f.svg?style=for-the-badge&logo=mysql&logoColor=white)

## 🌟 Features

### 📱 Android App
- **User Authentication** - Secure login for guards, teachers, and administrators, AT MGE KUPAL
- **Student Search** - Quick student lookup with violation history
- **Violation Recording** - Log multiple violation types with automatic penalty calculation
- **Offense Tracking** - Progressive penalty system (1st → 2nd → 3rd offense per violation type)
- **Real-time Sync** - Immediate backend synchronization
- **Configurable Settings** - Custom server configuration and preferences
- **Modern UI** - Built with Jetpack Compose for responsive design

### 🔧 Backend API
- **RESTful Endpoints** - Clean API structure for all operations
- **Secure Authentication** - Password hashing with backward compatibility
- **Input Validation** - Comprehensive data sanitization and SQL injection protection
- **Dynamic Penalties** - Automatic penalty assignment based on violation type and offense count
- **Dual Database Support** - Integration with violation and RFID systems
- **Transaction Safety** - Rollback protection for data integrity

### 🗄️ Database Features
- **Student Management** - Complete student records with course information
- **Violation Types** - Categorized violations (Dress Code, Minor, Major, Conduct)
- **Penalty Matrix** - Configurable penalties based on violation severity and repeat offenses
- **Offense Tracking** - Per-violation type offense counting with cycling (1→2→3→1)
- **Reporting Views** - Student statistics and violation summaries

## 🏗️ Architecture

### Frontend (Android)
```
app/
├── ui/                     # Jetpack Compose UI components
│   ├── screens/           # Login, Home, Settings, Student Violation
│   ├── theme/             # Material Design theme
│   └── viewmodel/         # MVVM ViewModels
├── data/                  # Data layer
│   ├── api/              # Retrofit API service
│   ├── model/            # Data models
│   ├── repository/       # Repository pattern
│   └── network/          # Network configuration
├── navigation/           # Navigation component
└── utils/               # Utilities and preferences
```

### Backend (PHP)
```
violation_api/
├── auth/                 # Authentication endpoints
├── students/            # Student management
├── violations/          # Violation CRUD operations
├── config/             # Database configuration
└── test/               # Connection testing
```

## 🚀 Quick Start

### Prerequisites
- **Android Development**: Android Studio, JDK 11+
- **Backend**: XAMPP (Apache + MySQL + PHP)
- **Database**: MySQL 5.7+

### 1. Clone Repository
```bash
git clone <repository-url>
cd Vaolation-slip-app-
```

### 2. Android App Setup
```bash
# Open in Android Studio
# Gradle will automatically sync dependencies

# Or build via command line
./gradlew assembleDebug
```

### 3. Backend Setup
```bash
# Copy backend to XAMPP
cp -r violation_api/ C:\xampp\htdocs\

# Start XAMPP services
# Import database schema from violation_api/database_sql/
# Run setup scripts (see Backend Setup section)
```

### 4. Database Setup
```sql
-- Import the main schema
SOURCE violation_api/database_sql/student_violation_db.sql;

-- Fix database views
SOURCE fix_database_views.sql;

-- Populate penalty matrix
SOURCE penalty_matrix_data.sql;
```

## 📋 Detailed Setup Guide

### Android App Configuration

1. **Open Project**
   ```bash
   # Open the project root in Android Studio
   # Gradle sync will happen automatically
   ```

2. **Configure Server**
   - Launch the app
   - Go to Settings → Server Configuration
   - Set your server IP address and port (default: 192.168.1.1:8080)
   - Save configuration

3. **Build & Run**
   ```bash
   ./gradlew assembleDebug          # Build APK
   ./gradlew installDebug           # Install on device
   ```

### Backend Setup

1. **Copy Files**
   ```bash
   # Copy the violation_api directory to XAMPP
   violation_api/ → C:\xampp\htdocs\violation_api\
   ```

2. **Database Setup**
   - Start XAMPP (Apache + MySQL)
   - Open phpMyAdmin
   - Create database: `student_violation_db`
   - Import: `violation_api/database_sql/student_violation_db.sql`
   - Run: `fix_database_views.sql`
   - Run: `penalty_matrix_data.sql`

3. **Test Connection**
   ```
   http://localhost/violation_api/test/connection.php
   ```

### Default Users
```
Username: guard1
Email: guard@violationsapp.com
Password: guard123

Username: teacher1  
Email: teacher@violationsapp.com
Password: teacher123
```

## 🔐 Security Features

### ✅ Implemented Security Measures
- **Password Hashing**: PHP `password_hash()` with auto-upgrade for legacy passwords
- **Input Validation**: Comprehensive sanitization and format validation
- **SQL Injection Protection**: Prepared statements throughout
- **Transaction Safety**: Database rollback on failures
- **Error Handling**: Secure error messages without system exposure

### 🚨 Security Recommendations
- Use HTTPS in production environments
- Change default passwords immediately
- Regularly update dependencies
- Monitor access logs
- Implement rate limiting for API endpoints

## 📊 Database Schema

### Key Tables
- **`students`** - Student information and enrollment details
- **`users`** - Staff authentication (guards, teachers, admins)
- **`violations`** - Violation records with offense tracking
- **`violation_types`** - Predefined violation categories
- **`penalty_matrix`** - Dynamic penalty rules
- **`student_violation_offense_counts`** - Per-violation offense tracking

### Views
- **`student_stats`** - Student overview with violation statistics
- **`violation_summary`** - Grouped violation history

## 🛠️ Development

### Tech Stack
- **Frontend**: Kotlin, Jetpack Compose, Retrofit, Navigation Component
- **Backend**: PHP 8+, MySQL 5.7+
- **Architecture**: MVVM, Repository Pattern, Clean Architecture
- **Build**: Gradle with Kotlin DSL, Version Catalog

### Code Structure
```kotlin
// Example: MVVM ViewModel
class StudentViolationViewModel(
    private val repository: ViolationRepository
) : ViewModel() {
    
    private val _uiState = MutableStateFlow(StudentViolationUiState())
    val uiState: StateFlow<StudentViolationUiState> = _uiState.asStateFlow()
    
    fun loadStudent(studentId: String) {
        viewModelScope.launch {
            repository.searchStudent(studentId)
                .onSuccess { student -> 
                    _uiState.value = _uiState.value.copy(student = student)
                }
        }
    }
}
```

### API Endpoints
```
POST /auth/login.php              # User authentication
GET  /students/search.php         # Student lookup
GET  /violations/types.php        # Available violation types
POST /violations/submit.php       # Submit violations
GET  /violations/student.php      # Student violation history
GET  /violations/offense_counts.php # Offense statistics
```

## 🧪 Testing

### Backend Testing
```bash
# Test database connection
curl http://localhost/violation_api/test/connection.php

# Test enhanced features
curl http://localhost/violation_api/test_enhanced_database.php
```

### Android Testing
```bash
# Run unit tests
./gradlew test

# Run instrumented tests
./gradlew connectedAndroidTest
```

## 📚 Documentation

- **[Backend Setup Guide](PHP_BACKEND_SETUP.md)** - Detailed backend configuration
- **[Backend Structure](BACKEND_STRUCTURE.md)** - File organization guide
- **[Database Fixes](fix_database_views.sql)** - Database repair scripts
- **[App Fixes Summary](APP_FIXES_SUMMARY.md)** - Complete list of improvements

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit changes (`git commit -m 'Add amazing feature'`)
4. Push to branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙋‍♂️ Support

### Common Issues

**Build Failures**
- Ensure JDK 11+ is installed
- Run `./gradlew clean` then `./gradlew build`
- Check internet connection for dependency downloads

**Connection Issues**
- Verify XAMPP is running (Apache + MySQL)
- Check firewall settings
- Confirm correct IP address in app settings

**Database Errors**
- Run `fix_database_views.sql` to repair broken views
- Ensure `penalty_matrix_data.sql` has been imported
- Check MySQL service status

### Contact
For technical support or questions:
- Create an issue in the repository
- Check existing documentation
- Review the troubleshooting guides

---

**Made with ❤️ for educational institutions**

*Streamlining student conduct management with modern technology*