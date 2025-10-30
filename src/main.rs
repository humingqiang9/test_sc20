use std::fs::File;
use std::io::Write;
use serde::{Serialize, Deserialize};

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    let user = User {
        name: "John Doe".to_string(),
        age: 30,
    };

    // Генерируем случайное имя файла
    let random_filename = format!("user_data_{}.json", rand::random::<u32>());
    
    // Сохраняем структуру в файл в формате JSON
    let json_data = serde_json::to_string(&user).expect("Failed to serialize user");
    let mut file = File::create(&random_filename).expect("Failed to create file");
    file.write_all(json_data.as_bytes()).expect("Failed to write to file");
    
    println!("User data saved to file: {}", random_filename);
}