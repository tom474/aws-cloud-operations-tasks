<?php
/**
 * Task Manager - Update Task Status
 */

require_once 'config.php';

$id = isset($_GET['id']) ? (int)$_GET['id'] : 0;
$status = isset($_GET['status']) ? $_GET['status'] : '';

$valid_statuses = ['pending', 'in_progress', 'completed'];

if ($id && in_array($status, $valid_statuses)) {
    $pdo = getDBConnection();
    
    if ($pdo) {
        try {
            $stmt = $pdo->prepare("UPDATE tasks SET status = :status WHERE id = :id");
            $stmt->execute([
                ':status' => $status,
                ':id' => $id
            ]);
        } catch (PDOException $e) {
            error_log("Failed to update task status: " . $e->getMessage());
        }
    }
}

header('Location: index.php');
exit;
?>
