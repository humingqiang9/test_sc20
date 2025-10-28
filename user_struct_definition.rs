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

// Пример использования структуры
fn example() {
    let user = User::new("Alice".to_string(), 30);
    println!("User: {:?}", user);
}