use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Определение структуры User с полями имя и возраст на языке Rust
#[derive(Debug, Clone)]
pub struct User {
    pub name: String,
    pub age: u32,
}

// Функция для создания нового пользователя
impl User {
    pub fn new(name: String, age: u32) -> Self {
        User { name, age }
    }
}

fn main() {
    // Создание экземпляра структуры
    let user = User::new("Alice".to_string(), 30);
    
    // Генерация "случайного" имени файла с использованием текущего времени
    let start = SystemTime::now();
    let since_the_epoch = start.duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    let random_filename = format!("user_data_{}.txt", since_the_epoch.as_nanos());
    
    // Преобразование данных пользователя в строку
    let user_data = format!("{{\"name\": \"{}\", \"age\": {}}}", user.name, user.age);
    
    // Запись в файл
    let mut file = File::create(&random_filename).expect("Failed to create file");
    file.write_all(user_data.as_bytes()).expect("Failed to write to file");
    
    println!("User data saved to file: {}", random_filename);
    println!("User: {:?}", user);
}