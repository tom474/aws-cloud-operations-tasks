<?php
/**
 * Health Check Endpoint for Load Balancer
 * Returns HTTP 200 if Apache and PHP are running
 */

header('Content-Type: application/json');

$health = [
    'status' => 'healthy',
    'timestamp' => date('Y-m-d H:i:s'),
    'php_version' => phpversion(),
    'instance_id' => @file_get_contents("http://169.254.169.254/latest/meta-data/instance-id") ?: 'unknown'
];

http_response_code(200);
echo json_encode($health, JSON_PRETTY_PRINT);
?>
echo json_encode($health, JSON_PRETTY_PRINT);
?>
