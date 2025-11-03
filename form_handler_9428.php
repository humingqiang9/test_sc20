<?php
/**
 * Form Processing Script
 * Handles form submissions, validates data, and saves to a file
 */

// Function to validate and sanitize input data
function validateInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Function to save form data to a file
function saveFormData($data) {
    $filename = 'form_data_' . date('Y-m-d') . '.txt';
    $log_entry = date('Y-m-d H:i:s') . " - " . json_encode($data) . "\n";
    
    // Attempt to save to a file in the current directory
    if (file_put_contents($filename, $log_entry, FILE_APPEND | LOCK_EX)) {
        return true;
    } else {
        error_log("Failed to save form data to $filename");
        return false;
    }
}

// Process form data if form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $errors = array();
    $formData = array();
    
    // Process name field
    if (isset($_POST["name"])) {
        $name = validateInput($_POST["name"]);
        if (empty($name)) {
            $errors[] = "Name is required";
        } else {
            $formData['name'] = $name;
        }
    }
    
    // Process email field
    if (isset($_POST["email"])) {
        $email = validateInput($_POST["email"]);
        if (empty($email)) {
            $errors[] = "Email is required";
        } else {
            if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
                $errors[] = "Invalid email format";
            } else {
                $formData['email'] = $email;
            }
        }
    }
    
    // Process message field
    if (isset($_POST["message"])) {
        $message = validateInput($_POST["message"]);
        if (empty($message)) {
            $errors[] = "Message is required";
        } else {
            $formData['message'] = $message;
        }
    }
    
    // If no errors, save the data
    if (empty($errors)) {
        if (saveFormData($formData)) {
            $success_message = "Form submitted successfully!";
        } else {
            $errors[] = "Failed to save form data";
        }
    }
}

// Generate a simple HTML form if no POST data
if ($_SERVER["REQUEST_METHOD"] != "POST") {
?>
<!DOCTYPE html>
<html>
<head>
    <title>Form Processing Example</title>
</head>
<body>
    <h2>Contact Form</h2>
    <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]);?>">
        <label for="name">Name:</label><br>
        <input type="text" id="name" name="name" required><br><br>
        
        <label for="email">Email:</label><br>
        <input type="email" id="email" name="email" required><br><br>
        
        <label for="message">Message:</label><br>
        <textarea id="message" name="message" rows="4" cols="50" required></textarea><br><br>
        
        <input type="submit" value="Submit">
    </form>
</body>
</html>
<?php
} else {
    // Display results after form submission
?>
<!DOCTYPE html>
<html>
<head>
    <title>Form Processing Result</title>
</head>
<body>
    <?php if (isset($success_message)): ?>
        <div style="color: green;">
            <h3>Success!</h3>
            <p><?php echo $success_message; ?></p>
            <p>Submitted data: <?php echo htmlspecialchars(print_r($formData, true)); ?></p>
        </div>
    <?php endif; ?>
    
    <?php if (!empty($errors)): ?>
        <div style="color: red;">
            <h3>Errors occurred:</h3>
            <ul>
            <?php foreach ($errors as $error): ?>
                <li><?php echo htmlspecialchars($error); ?></li>
            <?php endforeach; ?>
            </ul>
            <a href="<?php echo $_SERVER["PHP_SELF"]; ?>">Go back to form</a>
        </div>
    <?php endif; ?>
</body>
</html>
<?php
}
?>