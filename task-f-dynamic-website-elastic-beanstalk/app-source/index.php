<?php
/**
 * Task Manager - Main Page
 * A dynamic website demonstrating PHP and MySQL integration
 */

require_once 'config.php';

$pdo = getDBConnection();
$error_message = null;
$tasks = [];

if ($pdo) {
    try {
        initializeDatabase($pdo);
        
        // Handle status filter
        $filter = isset($_GET['filter']) ? $_GET['filter'] : 'all';
        
        // Build query based on filter
        $sql = "SELECT * FROM tasks";
        if ($filter !== 'all') {
            $sql .= " WHERE status = :status";
        }
        $sql .= " ORDER BY 
            CASE priority 
                WHEN 'high' THEN 1 
                WHEN 'medium' THEN 2 
                WHEN 'low' THEN 3 
            END, 
            due_date ASC";
        
        $stmt = $pdo->prepare($sql);
        if ($filter !== 'all') {
            $stmt->bindParam(':status', $filter);
        }
        $stmt->execute();
        $tasks = $stmt->fetchAll();
        
        // Get task statistics
        $stats_sql = "SELECT 
            COUNT(*) as total,
            SUM(CASE WHEN status = 'pending' THEN 1 ELSE 0 END) as pending,
            SUM(CASE WHEN status = 'in_progress' THEN 1 ELSE 0 END) as in_progress,
            SUM(CASE WHEN status = 'completed' THEN 1 ELSE 0 END) as completed
            FROM tasks";
        $stats = $pdo->query($stats_sql)->fetch();
        
    } catch (PDOException $e) {
        $error_message = "Database error: " . $e->getMessage();
    }
} else {
    $error_message = "Unable to connect to database. Please check your configuration.";
}

// Get instance metadata for display (shows which EC2 instance is serving)
$instance_id = @file_get_contents("http://169.254.169.254/latest/meta-data/instance-id") ?: 'Local Development';
$availability_zone = @file_get_contents("http://169.254.169.254/latest/meta-data/placement/availability-zone") ?: 'N/A';
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Task Manager - AWS Dynamic Website</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>📋 Task Manager</h1>
            <p class="subtitle">AWS Dynamic Website with PHP & MySQL</p>
        </header>

        <?php if ($error_message): ?>
            <div class="alert alert-error">
                <strong>Error:</strong> <?php echo htmlspecialchars($error_message); ?>
            </div>
        <?php endif; ?>

        <?php if ($pdo): ?>
            <!-- Statistics Dashboard -->
            <div class="stats-container">
                <div class="stat-card">
                    <span class="stat-number"><?php echo $stats['total'] ?? 0; ?></span>
                    <span class="stat-label">Total Tasks</span>
                </div>
                <div class="stat-card pending">
                    <span class="stat-number"><?php echo $stats['pending'] ?? 0; ?></span>
                    <span class="stat-label">Pending</span>
                </div>
                <div class="stat-card in-progress">
                    <span class="stat-number"><?php echo $stats['in_progress'] ?? 0; ?></span>
                    <span class="stat-label">In Progress</span>
                </div>
                <div class="stat-card completed">
                    <span class="stat-number"><?php echo $stats['completed'] ?? 0; ?></span>
                    <span class="stat-label">Completed</span>
                </div>
            </div>

            <!-- Action Bar -->
            <div class="action-bar">
                <a href="add.php" class="btn btn-primary">+ Add New Task</a>
                <div class="filter-group">
                    <span>Filter:</span>
                    <a href="?filter=all" class="btn btn-filter <?php echo $filter === 'all' ? 'active' : ''; ?>">All</a>
                    <a href="?filter=pending" class="btn btn-filter <?php echo $filter === 'pending' ? 'active' : ''; ?>">Pending</a>
                    <a href="?filter=in_progress" class="btn btn-filter <?php echo $filter === 'in_progress' ? 'active' : ''; ?>">In Progress</a>
                    <a href="?filter=completed" class="btn btn-filter <?php echo $filter === 'completed' ? 'active' : ''; ?>">Completed</a>
                </div>
            </div>

            <!-- Task List -->
            <div class="task-list">
                <?php if (empty($tasks)): ?>
                    <div class="empty-state">
                        <p>No tasks found. <a href="add.php">Create your first task!</a></p>
                    </div>
                <?php else: ?>
                    <?php foreach ($tasks as $task): ?>
                        <div class="task-card priority-<?php echo $task['priority']; ?> status-<?php echo $task['status']; ?>">
                            <div class="task-header">
                                <h3><?php echo htmlspecialchars($task['title']); ?></h3>
                                <span class="priority-badge <?php echo $task['priority']; ?>">
                                    <?php echo ucfirst($task['priority']); ?>
                                </span>
                            </div>
                            <p class="task-description">
                                <?php echo nl2br(htmlspecialchars($task['description'] ?: 'No description')); ?>
                            </p>
                            <div class="task-meta">
                                <span class="status-badge <?php echo $task['status']; ?>">
                                    <?php echo ucfirst(str_replace('_', ' ', $task['status'])); ?>
                                </span>
                                <?php if ($task['due_date']): ?>
                                    <span class="due-date">
                                        📅 Due: <?php echo date('M d, Y', strtotime($task['due_date'])); ?>
                                    </span>
                                <?php endif; ?>
                                <span class="created-date">
                                    Created: <?php echo date('M d, Y H:i', strtotime($task['created_at'])); ?>
                                </span>
                            </div>
                            <div class="task-actions">
                                <a href="edit.php?id=<?php echo $task['id']; ?>" class="btn btn-small btn-edit">Edit</a>
                                <a href="update_status.php?id=<?php echo $task['id']; ?>&status=in_progress" 
                                   class="btn btn-small btn-progress" 
                                   <?php echo $task['status'] === 'in_progress' ? 'style="display:none;"' : ''; ?>>
                                    Start
                                </a>
                                <a href="update_status.php?id=<?php echo $task['id']; ?>&status=completed" 
                                   class="btn btn-small btn-complete"
                                   <?php echo $task['status'] === 'completed' ? 'style="display:none;"' : ''; ?>>
                                    Complete
                                </a>
                                <a href="delete.php?id=<?php echo $task['id']; ?>" 
                                   class="btn btn-small btn-delete"
                                   onclick="return confirm('Are you sure you want to delete this task?');">
                                    Delete
                                </a>
                            </div>
                        </div>
                    <?php endforeach; ?>
                <?php endif; ?>
            </div>
        <?php endif; ?>

        <!-- Server Info Footer -->
        <footer class="server-info">
            <p>
                <strong>Instance ID:</strong> <?php echo htmlspecialchars($instance_id); ?> | 
                <strong>Availability Zone:</strong> <?php echo htmlspecialchars($availability_zone); ?> |
                <strong>Server Time:</strong> <?php echo date('Y-m-d H:i:s'); ?>
            </p>
        </footer>
    </div>
</body>
</html>
