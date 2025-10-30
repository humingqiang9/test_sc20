use serde::{Serialize, Deserialize};
use std::fs::File;
use std::io::Write;
use rand::distributions::Alphanumeric;
use rand::{thread_rng, Rng};

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let random_string: String = thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect();
    let filename = format!("user_data_{}.json", random_string);

    // Сериализуем структуру в JSON и сохраняем в файл
    let json_data = serde_json::to_string(&user).expect("Serialization failed");
    let mut file = File::create(&filename).expect("File creation failed");
    file.write_all(json_data.as_bytes()).expect("Write failed");

    println!("Структура пользователя сохранена в файл: {}", filename);
}