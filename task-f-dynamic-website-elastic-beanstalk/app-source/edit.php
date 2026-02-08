<?php
/**
 * Task Manager - Edit Task
 */

require_once 'config.php';

$pdo = getDBConnection();
$error_message = null;
$task = null;

$id = isset($_GET['id']) ? (int)$_GET['id'] : 0;

if (!$id) {
    header('Location: index.php');
    exit;
}

if ($pdo) {
    try {
        // Fetch existing task
        $stmt = $pdo->prepare("SELECT * FROM tasks WHERE id = :id");
        $stmt->execute([':id' => $id]);
        $task = $stmt->fetch();
        
        if (!$task) {
            header('Location: index.php');
            exit;
        }
        
        // Handle form submission
        if ($_SERVER['REQUEST_METHOD'] === 'POST') {
            $title = trim($_POST['title'] ?? '');
            $description = trim($_POST['description'] ?? '');
            $priority = $_POST['priority'] ?? 'medium';
            $status = $_POST['status'] ?? 'pending';
            $due_date = $_POST['due_date'] ?? null;
            
            if (empty($title)) {
                $error_message = "Task title is required.";
            } else {
                $sql = "UPDATE tasks SET title = :title, description = :description, 
                        priority = :priority, status = :status, due_date = :due_date 
                        WHERE id = :id";
                $stmt = $pdo->prepare($sql);
                $stmt->execute([
                    ':title' => $title,
                    ':description' => $description,
                    ':priority' => $priority,
                    ':status' => $status,
                    ':due_date' => $due_date ?: null,
                    ':id' => $id
                ]);
                
                header('Location: index.php?updated=1');
                exit;
            }
        }
    } catch (PDOException $e) {
        $error_message = "Database error: " . $e->getMessage();
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Task - Task Manager</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>✏️ Edit Task</h1>
            <a href="index.php" class="back-link">← Back to Task List</a>
        </header>

        <?php if ($error_message): ?>
            <div class="alert alert-error"><?php echo htmlspecialchars($error_message); ?></div>
        <?php endif; ?>

        <?php if (!$pdo || !$task): ?>
            <div class="alert alert-error">Unable to load task.</div>
        <?php else: ?>
            <form method="POST" class="task-form">
                <div class="form-group">
                    <label for="title">Task Title *</label>
                    <input type="text" id="title" name="title" required 
                           value="<?php echo htmlspecialchars($_POST['title'] ?? $task['title']); ?>"
                           placeholder="Enter task title">
                </div>

                <div class="form-group">
                    <label for="description">Description</label>
                    <textarea id="description" name="description" rows="4" 
                              placeholder="Enter task description"><?php echo htmlspecialchars($_POST['description'] ?? $task['description']); ?></textarea>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="priority">Priority</label>
                        <select id="priority" name="priority">
                            <?php $currentPriority = $_POST['priority'] ?? $task['priority']; ?>
                            <option value="low" <?php echo $currentPriority === 'low' ? 'selected' : ''; ?>>Low</option>
                            <option value="medium" <?php echo $currentPriority === 'medium' ? 'selected' : ''; ?>>Medium</option>
                            <option value="high" <?php echo $currentPriority === 'high' ? 'selected' : ''; ?>>High</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="status">Status</label>
                        <select id="status" name="status">
                            <?php $currentStatus = $_POST['status'] ?? $task['status']; ?>
                            <option value="pending" <?php echo $currentStatus === 'pending' ? 'selected' : ''; ?>>Pending</option>
                            <option value="in_progress" <?php echo $currentStatus === 'in_progress' ? 'selected' : ''; ?>>In Progress</option>
                            <option value="completed" <?php echo $currentStatus === 'completed' ? 'selected' : ''; ?>>Completed</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="due_date">Due Date</label>
                        <input type="date" id="due_date" name="due_date" 
                               value="<?php echo htmlspecialchars($_POST['due_date'] ?? $task['due_date'] ?? ''); ?>">
                    </div>
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn btn-primary">Update Task</button>
                    <a href="index.php" class="btn btn-secondary">Cancel</a>
                </div>
            </form>
        <?php endif; ?>
    </div>
</body>
</html>
