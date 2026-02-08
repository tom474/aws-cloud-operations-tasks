<?php
/**
 * Database Configuration for Elastic Beanstalk
 * Retrieves connection parameters from environment variables set by EB
 */

function getDatabaseConfig() {
    // Elastic Beanstalk sets these environment variables
    // when connecting to RDS or via option settings
    return [
        'host' => getenv('RDS_HOSTNAME') ?: 'localhost',
        'name' => getenv('RDS_DB_NAME') ?: 'taskmanager',
        'user' => getenv('RDS_USERNAME') ?: 'admin',
        'pass' => getenv('RDS_PASSWORD') ?: 'password'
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

function initializeDatabase($pdo = null) {
    if (!$pdo) {
        $pdo = getDBConnection();
    }
    if (!$pdo) {
        return false;
    }
    
    try {
        // Create tasks table if it doesn't exist
        $sql = "CREATE TABLE IF NOT EXISTS tasks (
            id INT AUTO_INCREMENT PRIMARY KEY,
            title VARCHAR(255) NOT NULL,
            description TEXT,
            status ENUM('pending', 'in_progress', 'completed') DEFAULT 'pending',
            priority ENUM('low', 'medium', 'high') DEFAULT 'medium',
            due_date DATE NULL,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
            updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4";
        
        $pdo->exec($sql);
        return true;
    } catch (PDOException $e) {
        error_log("Database initialization failed: " . $e->getMessage());
        return false;
    }
}
?>
