# Backend Structure - UPDATED

## Use ONLY the violation_api/ directory for backend

The backend files are now properly organized in the `violation_api/` directory:

```
violation_api/
├── config/
│   └── database.php                    ✅ Database connection
├── auth/
│   ├── login.php                       ✅ Secure login with password hashing
│   └── register.php                    ✅ Secure registration
├── students/
│   └── search.php                      ✅ Student search with input validation
├── violations/
│   ├── types.php                       ✅ Get violation types
│   ├── submit.php                      ✅ Submit violations (with security fixes)
│   ├── student.php                     ✅ Get student violations
│   └── offense_counts.php              ✅ Get offense counts
├── test/
│   └── connection.php                  ✅ Test connection
└── test_enhanced_database.php          ✅ Database test page
```

## Security Improvements Made

1. **Password Security**: 
   - Login now supports both hashed and plain text passwords (auto-upgrades)
   - Registration uses password_hash() 
   - Backward compatibility for existing plain text passwords

2. **Input Validation**:
   - All inputs are trimmed and validated
   - Student ID format validation
   - Array validation for violations
   - SQL injection protection with prepared statements

3. **Error Handling**:
   - Proper error messages
   - Database transaction rollbacks on failure

## Setup Instructions

1. Copy the entire `violation_api/` folder to `C:\xampp\htdocs\`
2. Import the database schema
3. Run penalty_matrix_data.sql 
4. Test with: `http://localhost/violation_api/test/connection.php`

## Android App Configuration

The app should be configured to point to: `http://your-server-ip:port/violation_api/`

## Removed Files

- Deleted duplicate root-level PHP directories (auth/, config/, students/, test/, violations/)
- These were causing confusion about which backend to use
- Now there's only ONE backend structure to maintain