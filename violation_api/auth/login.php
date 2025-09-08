<?php
require_once '../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    sendResponse(false, "Only POST method is allowed");
}

$data = json_decode(file_get_contents("php://input"));

if (!$data || !isset($data->email) || !isset($data->password)) {
    sendResponse(false, "Email and password are required");
}

$database = new Database();
$conn = $database->getViolationConnection();

if (!$conn) {
    sendResponse(false, "Database connection failed");
}

try {
    $query = "SELECT * FROM users WHERE email = :email";
    $stmt = $conn->prepare($query);
    $stmt->bindParam(":email", $data->email);
    $stmt->execute();

    if ($stmt->rowCount() > 0) {
        $user = $stmt->fetch(PDO::FETCH_ASSOC);
        
        // Check if password is hashed (starts with $2y$) or plain text
        if (substr($user['password'], 0, 4) === '$2y$') {
            // Password is hashed, use password_verify()
            if (password_verify($data->password, $user['password'])) {
                unset($user['password']); // Don't send password back
                sendResponse(true, "Login successful", $user);
            } else {
                sendResponse(false, "Invalid credentials");
            }
        } else {
            // Legacy plain text password - verify directly and then hash it
            if ($user['password'] === $data->password) {
                // Hash the password for future use
                $hashedPassword = password_hash($data->password, PASSWORD_DEFAULT);
                $updateQuery = "UPDATE users SET password = :hashedPassword WHERE id = :userId";
                $updateStmt = $conn->prepare($updateQuery);
                $updateStmt->bindParam(":hashedPassword", $hashedPassword);
                $updateStmt->bindParam(":userId", $user['id']);
                $updateStmt->execute();
                
                unset($user['password']); // Don't send password back
                sendResponse(true, "Login successful (password upgraded)", $user);
            } else {
                sendResponse(false, "Invalid credentials");
            }
        }
    } else {
        sendResponse(false, "User not found");
    }
    
} catch(PDOException $exception) {
    sendResponse(false, "Login failed: " . $exception->getMessage());
}
?>