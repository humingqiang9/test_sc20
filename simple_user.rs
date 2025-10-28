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
    
    // Метод для преобразования пользователя в строку
    pub fn to_string(&self) -> String {
        format!("User{{name: \"{}\", age: {}}}", self.name, self.age)
    }
}

fn main() {
    // Создание экземпляра структуры
    let user = User::new("Alice".to_string(), 30);
    
    // Сохранение в файл в текстовом формате
    use std::fs::File;
    use std::io::Write;
    
    // Генерация "случайного" имени файла с использованием текущего времени
    // Так как мы не можем использовать rand без дополнительных зависимостей
    let start = std::time::SystemTime::now();
    let since_the_epoch = start.duration_since(std::time::UNIX_EPOCH)
        .expect("Time went backwards");
    let random_filename = format!("user_data_{}.txt", since_the_epoch.as_nanos());
    
    let data = user.to_string();
    
    let mut file = File::create(&random_filename).expect("Failed to create file");
    writeln!(file, "{}", data).expect("Failed to write to file");
    
    println!("User data saved to file: {}", random_filename);
    println!("User: {:?}", user);
}