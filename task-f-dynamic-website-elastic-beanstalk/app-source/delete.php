<?php
/**
 * Task Manager - Delete Task
 */

require_once 'config.php';

$id = isset($_GET['id']) ? (int)$_GET['id'] : 0;

if ($id) {
    $pdo = getDBConnection();
    
    if ($pdo) {
        try {
            $stmt = $pdo->prepare("DELETE FROM tasks WHERE id = :id");
            $stmt->execute([':id' => $id]);
        } catch (PDOException $e) {
            error_log("Failed to delete task: " . $e->getMessage());
        }
    }
}

header('Location: index.php?deleted=1');
exit;
?>
