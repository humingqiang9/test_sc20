<?php
// Database connection configuration
$host = "localhost";
$username = "your_username";
$password = "your_password";
$database = "your_database";

// Create connection
$conn = new mysqli($host, $username, $password, $database);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

echo "Connected successfully to the database!<br>";

// Example query (you can modify this as needed)
$sql = "SELECT 1 as test";
$result = $conn->query($sql);

if ($result && $result->num_rows > 0) {
    echo "Query executed successfully!";
} else {
    echo "No results or query failed.";
}

// Close connection
$conn->close();
?>