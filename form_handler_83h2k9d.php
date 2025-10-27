<?php
/**
 * Form Processing Script
 * Handles form submission, validates input, and processes data
 */

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define allowed methods
$allowedMethods = ['GET', 'POST'];
if (!in_array($_SERVER['REQUEST_METHOD'], $allowedMethods)) {
    http_response_code(405);
    die('Method not allowed');
}

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Function to validate email
function validateEmail($email) {
    return filter_var($email, FILTER_VALIDATE_EMAIL);
}

// Process form if submitted via POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Initialize variables
    $name = $email = $message = "";
    $nameErr = $emailErr = $messageErr = "";
    $isValid = true;

    // Process name
    if (empty($_POST["name"])) {
        $nameErr = "Name is required";
        $isValid = false;
    } else {
        $name = sanitizeInput($_POST["name"]);
        if (!preg_match("/^[a-zA-Z-' ]*$/", $name)) {
            $nameErr = "Only letters, white space, hyphen and apostrophe allowed";
            $isValid = false;
        }
    }

    // Process email
    if (empty($_POST["email"])) {
        $emailErr = "Email is required";
        $isValid = false;
    } else {
        $email = sanitizeInput($_POST["email"]);
        if (!validateEmail($email)) {
            $emailErr = "Invalid email format";
            $isValid = false;
        }
    }

    // Process message
    if (empty($_POST["message"])) {
        $messageErr = "Message is required";
        $isValid = false;
    } else {
        $message = sanitizeInput($_POST["message"]);
    }

    // If all validations pass, save to file or database
    if ($isValid) {
        // Prepare data to save
        $formData = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        ];

        // Save to a file (in a real application you might save to a database)
        $logFile = 'form_submissions.json';
        $existingData = [];
        
        if (file_exists($logFile)) {
            $existingData = json_decode(file_get_contents($logFile), true) ?: [];
        }
        
        $existingData[] = $formData;
        file_put_contents($logFile, json_encode($existingData, JSON_PRETTY_PRINT));

        // Success response
        $successMessage = "Form submitted successfully! Thank you for your message, " . htmlspecialchars($name) . ".";
    }
}

?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Handler</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 600px;
            margin: 50px auto;
            padding: 20px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        input[type="text"], input[type="email"], textarea {
            width: 100%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }
        textarea {
            height: 100px;
            resize: vertical;
        }
        .error {
            color: red;
            font-size: 0.9em;
        }
        .success {
            color: green;
            background-color: #d4edda;
            border: 1px solid #c3e6cb;
            padding: 10px;
            border-radius: 4px;
            margin-bottom: 15px;
        }
        .submit-btn {
            background-color: #007cba;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .submit-btn:hover {
            background-color: #005a87;
        }
    </style>
</head>
<body>
    <h1>Contact Form</h1>
    
    <?php if (isset($successMessage)): ?>
        <div class="success"><?php echo $successMessage; ?></div>
    <?php endif; ?>
    
    <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo isset($_POST['name']) ? htmlspecialchars($_POST['name']) : ''; ?>" required>
            <span class="error"><?php echo $nameErr; ?></span>
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<?php echo isset($_POST['email']) ? htmlspecialchars($_POST['email']) : ''; ?>" required>
            <span class="error"><?php echo $emailErr; ?></span>
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message" required><?php echo isset($_POST['message']) ? htmlspecialchars($_POST['message']) : ''; ?></textarea>
            <span class="error"><?php echo $messageErr; ?></span>
        </div>
        
        <button type="submit" class="submit-btn">Submit</button>
    </form>
    
    <div style="margin-top: 30px;">
        <h3>How this form handler works:</h3>
        <ul>
            <li>Validates required fields</li>
            <li>Sanitizes all input data to prevent XSS</li>
            <li>Validates email format</li>
            <li>Saves form data to a JSON file</li>
            <li>Provides user feedback</li>
        </ul>
    </div>
</body>
</html>