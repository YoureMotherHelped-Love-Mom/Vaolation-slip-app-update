# Violation API - UPDATED PHP Backend Setup

## ⚠️ IMPORTANT: Use Only violation_api/ Directory

The duplicate root-level PHP files have been removed. Use ONLY the `violation_api/` directory.

## File Structure for C:\xampp\htdocs\violation_api\

```
violation_api/
├── config/
│   └── database.php                    ✅ Database connection configuration
│
├── auth/
│   ├── login.php                       ✅ Secure user login (password hashing)
│   └── register.php                    ✅ Secure user registration
│
├── students/
│   └── search.php                      ✅ Student search with input validation
│
├── violations/
│   ├── types.php                       ✅ Get violation types from database
│   ├── submit.php                      ✅ Submit violations (security enhanced)
│   ├── student.php                     ✅ Get student violations
│   └── offense_counts.php              ✅ Get real offense counts per violation type
│
├── test/
│   └── connection.php                  ✅ Basic database connection test
│
└── test_enhanced_database.php          ✅ Complete database feature test
```

## Security Enhancements ✅

### 1. Password Security
- ✅ **Login**: Now supports both hashed and plain text passwords (auto-upgrades legacy passwords)
- ✅ **Registration**: Uses `password_hash()` for secure password storage
- ✅ **Backward Compatibility**: Existing plain text passwords work and get upgraded automatically

### 2. Input Validation & SQL Injection Prevention
- ✅ **Input Sanitization**: All inputs are trimmed and validated
- ✅ **Student ID Validation**: Format validation with regex
- ✅ **Array Validation**: Proper validation for violation arrays
- ✅ **Prepared Statements**: All SQL queries use prepared statements

### 3. Error Handling
- ✅ **Transaction Safety**: Database transactions with rollback on failure
- ✅ **Proper Error Messages**: Clear error responses without exposing system details

## Setup Instructions

## Setup Instructions

### 1. Copy Files to XAMPP
Copy the `violation_api/` directory to `C:\xampp\htdocs\`:

**Final structure should be:**
```
C:\xampp\htdocs\violation_api\
├── config\database.php
├── auth\login.php
├── auth\register.php
└── ... (other files)
```

### 2. Import Database Schema
Import the `violation_api/database_sql/student_violation_db.sql` file into phpMyAdmin or MySQL

### 3. Fix Database Views (IMPORTANT)
Run the `fix_database_views.sql` script to fix broken views:
```sql
-- Execute this in phpMyAdmin for student_violation_db database
SOURCE fix_database_views.sql;
```

### 4. Populate Penalty Matrix
Run the penalty_matrix_data.sql file to populate penalty data:
```sql
-- Execute this in phpMyAdmin for student_violation_db database
SOURCE penalty_matrix_data.sql;
```

### 5. Test Setup
1. Start XAMPP (Apache and MySQL)
2. Test basic connection: http://192.168.1.4:8080/violation_api/test/connection.php
3. Test enhanced database: http://192.168.1.4:8080/violation_api/test_enhanced_database.php

## API Endpoints

### Authentication
- **POST** `/auth/login.php` - User login
- **POST** `/auth/register.php` - User registration (dual database)

### Student Management
- **GET** `/students/search.php?student_id=XXX` - Search student with stats

### Violation Management
- **GET** `/violations/types.php` - Get all violation types
- **POST** `/violations/submit.php` - Submit violations with offense tracking
- **GET** `/violations/student.php?student_id=XXX` - Get student violation history
- **GET** `/violations/offense_counts.php?student_id=XXX` - Get offense counts per violation type

### Testing
- **GET** `/test/connection.php` - Basic connection test
- **GET** `/test_enhanced_database.php` - Complete database feature test

## Database Integration Features

✅ **penalty_matrix** - Dynamic penalty assignment based on violation type and offense count
❌ **student_offense_counts** - REMOVED (was causing bugs with per-violation tracking)
✅ **student_violation_offense_counts** - Specific violation type offense tracking per student
✅ **student_stats view** - Enhanced student search (FIXED to work without deleted table)
✅ **violation_summary view** - Violation history with grouped violation types

## Android App Integration

The Android app should be configured to use: `http://your-server-ip:port/violation_api/`

## Fixed Issues

✅ **Security**: Password hashing, input validation, SQL injection prevention
✅ **File Structure**: Removed duplicate PHP files, single backend location
✅ **Database Views**: Fixed broken student_stats view
✅ **Data Consistency**: Cleaned up duplicate violation types
✅ **Error Handling**: Proper transaction management and error responses

The Android app will now:
1. Use real database offense counts instead of random numbers
2. Get dynamic penalties from penalty_matrix
3. Track offense progression properly
4. Display consistent offense indicators
5. Support full CRUD operations for violations

## Next Steps

1. Copy all files to XAMPP directory
2. Import database and penalty data
3. Test all endpoints
4. Configure Android app IP settings to point to your XAMPP server
5. Test violation submission and offense tracking

The offense indicator system will now work with real database data! 🎯