use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Define an enum to demonstrate match usage
#[derive(Debug)]
enum Status {
    Active,
    Inactive,
    Pending,
    Error(String),
}

// Function that uses match to handle different enum values
fn handle_status(status: &Status) -> String {
    match status {
        Status::Active => "The system is active and running smoothly.".to_string(),
        Status::Inactive => "The system is currently inactive.".to_string(),
        Status::Pending => "The system is in pending state, waiting for confirmation.".to_string(),
        Status::Error(msg) => format!("Error occurred: {}", msg),
    }
}

// Generate a random filename based on current timestamp
fn generate_random_filename() -> String {
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    format!("output_{}.txt", now.as_secs())
}

fn main() {
    // Create different enum values to demonstrate match
    let statuses = vec![
        Status::Active,
        Status::Inactive,
        Status::Pending,
        Status::Error("Connection timeout".to_string()),
    ];

    // Process each status with match and collect results
    let mut output_content = String::new();
    output_content.push_str("Rust Match Expression Example Output\n");
    output_content.push_str("==================================\n\n");

    for status in &statuses {
        let result = handle_status(status);
        output_content.push_str(&format!("{:?}: {}\n", status, result));
    }

    // Generate random filename and write to file
    let filename = generate_random_filename();
    let mut file = File::create(&filename).expect("Unable to create file");
    file.write_all(output_content.as_bytes()).expect("Unable to write to file");

    println!("Results saved to file: {}", filename);
    println!("\nContent written to file:\n{}", output_content);
}