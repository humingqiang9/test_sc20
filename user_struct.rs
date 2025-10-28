// Определение структуры User с полями имя и возраст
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
    
    // Сохранение в файл в формате JSON
    use std::fs::File;
    use std::io::Write;
    
    // Генерация случайного имени файла
    let random_filename = format!("user_data_{}.json", rand::random::<u32>());
    let json_data = serde_json::to_string(&user).expect("Failed to serialize user");
    
    let mut file = File::create(&random_filename).expect("Failed to create file");
    file.write_all(json_data.as_bytes()).expect("Failed to write to file");
    
    println!("User data saved to file: {}", random_filename);
    println!("User: {:?}", user);
}

// Зависимости, которые потребуются для этого кода:
// [dependencies]
// serde = { version = "1.0", features = ["derive"] }
// serde_json = "1.0"
// rand = "0.8"