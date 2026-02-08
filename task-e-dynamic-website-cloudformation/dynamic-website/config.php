<?php
/**
 * Database Configuration
 * Retrieves connection parameters from AWS Systems Manager Parameter Store
 */

function getSSMParameter($parameterName) {
    // Use AWS CLI to get parameter from Parameter Store
    $command = "aws ssm get-parameter --name \"$parameterName\" --with-decryption --query 'Parameter.Value' --output text 2>/dev/null";
    $value = trim(shell_exec($command));
    
    if (empty($value) || $value === 'null') {
        return null;
    }
    return $value;
}

function getDatabaseConfig() {
    // Try to get credentials from Parameter Store first
    $db_host = getSSMParameter('/taskmanager/db/host');
    $db_name = getSSMParameter('/taskmanager/db/name');
    $db_user = getSSMParameter('/taskmanager/db/username');
    $db_pass = getSSMParameter('/taskmanager/db/password');
    
    // Fallback to environment variables or defaults for local development
    if (empty($db_host)) {
        $db_host = getenv('DB_HOST') ?: 'localhost';
    }
    if (empty($db_name)) {
        $db_name = getenv('DB_NAME') ?: 'taskmanager';
    }
    if (empty($db_user)) {
        $db_user = getenv('DB_USER') ?: 'admin';
    }
    if (empty($db_pass)) {
        $db_pass = getenv('DB_PASS') ?: 'password';
    }
    
    return [
        'host' => $db_host,
        'name' => $db_name,
        'user' => $db_user,
        'pass' => $db_pass
    ];
}

function getDBConnection() {
    $config = getDatabaseConfig();
    
    try {
        $dsn = "mysql:host={$config['host']};dbname={$config['name']};charset=utf8mb4";
        $pdo = new PDO($dsn, $config['user'], $config['pass'], [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            PDO::ATTR_EMULATE_PREPARES => false
        ]);
        return $pdo;
    } catch (PDOException $e) {
        error_log("Database connection failed: " . $e->getMessage());
        return null;
    }
}

// Initialize database tables if they don't exist
function initializeDatabase($pdo) {
    $sql = "CREATE TABLE IF NOT EXISTS tasks (
        id INT AUTO_INCREMENT PRIMARY KEY,
        title VARCHAR(255) NOT NULL,
        description TEXT,
        priority ENUM('low', 'medium', 'high') DEFAULT 'medium',
        status ENUM('pending', 'in_progress', 'completed') DEFAULT 'pending',
        due_date DATE,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4";
    
    $pdo->exec($sql);
}
?>
