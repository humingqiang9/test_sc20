<?php
/**
 * PHP Script to Connect to MySQL Database
 * 
 * This script demonstrates different methods to connect to a MySQL database
 * using both MySQLi (procedural and object-oriented) and PDO approaches.
 */

// Database configuration
$servername = "localhost";  // Change this to your MySQL server address
$username = "your_username"; // Change this to your MySQL username
$password = "your_password"; // Change this to your MySQL password
$database = "your_database"; // Change this to your database name
$port = 3306;               // Default MySQL port

// Method 1: MySQLi Object-Oriented Approach
echo "<h2>Method 1: MySQLi Object-Oriented Approach</h2>\n";
\$mysqli = new mysqli(\$servername, \$username, \$password, \$database, \$port);

// Check connection
if (\$mysqli->connect_error) {
    die("Connection failed: " . \$mysqli->connect_error);
}
echo "Connected successfully to MySQL using MySQLi OOP<br>\n";

// Perform a simple query to test the connection
\$result = \$mysqli->query("SELECT VERSION() as version");
if (\$result) {
    \$row = \$result->fetch_assoc();
    echo "MySQL Version: " . \$row['version'] . "<br>\n";
    \$result->free();
}

\$mysqli->close();

// Method 2: MySQLi Procedural Approach
echo "<h2>Method 2: MySQLi Procedural Approach</h2>\n";
\$connection = mysqli_connect(\$servername, \$username, \$password, \$database, \$port);

// Check connection
if (!$connection) {
    die("Connection failed: " . mysqli_connect_error());
}
echo "Connected successfully to MySQL using MySQLi Procedural<br>\n";

// Perform a simple query to test the connection
\$result = mysqli_query(\$connection, "SELECT VERSION() as version");
if (\$result) {
    \$row = mysqli_fetch_assoc(\$result);
    echo "MySQL Version: " . \$row['version'] . "<br>\n";
    mysqli_free_result(\$result);
}

mysqli_close(\$connection);

// Method 3: PDO Approach
echo "<h2>Method 3: PDO Approach</h2>\n";
try {
    \$dsn = "mysql:host=\$servername;port=\$port;dbname=\$database;charset=utf8mb4";
    \$pdo = new PDO(\$dsn, \$username, \$password, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES => false
    ]);
    echo "Connected successfully to MySQL using PDO<br>\n";
    
    // Perform a simple query to test the connection
    \$stmt = \$pdo->query("SELECT VERSION() as version");
    \$row = \$stmt->fetch();
    echo "MySQL Version: " . \$row['version'] . "<br>\n";
    
} catch (PDOException \$e) {
    echo "Connection failed: " . \$e->getMessage() . "<br>\n";
}

echo "<h2>Connection Test Complete</h2>\n";

?>