<?php
/**
 * Form Processing Script
 * Handles form submission and processes the data
 */

// Function to generate a random filename
function generateRandomFileName($extension = 'php') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < 10; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString . '.' . $extension;
}

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $formData = [];
    
    // Sanitize and validate input data
    foreach ($_POST as $key => $value) {
        $formData[$key] = htmlspecialchars(trim($value), ENT_QUOTES, 'UTF-8');
    }
    
    // Example: Save form data to a file (optional)
    $logData = date('Y-m-d H:i:s') . " - Form submission:\n";
    foreach ($formData as $key => $value) {
        $logData .= "$key: $value\n";
    }
    $logData .= "---\n";
    
    // Write to log file
    file_put_contents('form_submissions.log', $logData, FILE_APPEND | LOCK_EX);
    
    // Prepare response
    $response = [
        'status' => 'success',
        'message' => 'Form submitted successfully!',
        'data' => $formData
    ];
    
    // Return JSON response (for AJAX) or show HTML
    header('Content-Type: application/json');
    echo json_encode($response);
} else {
    // Display a simple form for testing
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Sample Form</title>
    </head>
    <body>
        <h2>Sample Form</h2>
        <form method="post" action="">
            <p>
                <label for="name">Name:</label><br>
                <input type="text" id="name" name="name" required>
            </p>
            <p>
                <label for="email">Email:</label><br>
                <input type="email" id="email" name="email" required>
            </p>
            <p>
                <label for="message">Message:</label><br>
                <textarea id="message" name="message" rows="5" cols="40"></textarea>
            </p>
            <p>
                <input type="submit" value="Submit">
            </p>
        </form>
    </body>
    </html>
    <?php
}
?>