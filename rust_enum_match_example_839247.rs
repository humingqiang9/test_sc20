// Define an enum to represent different types of messages
#[derive(Debug)]
enum Message {
    Quit,
    Move { x: i32, y: i32 },
    Write(String),
    ChangeColor(i32, i32, i32),
}

// Function that uses match to handle different enum values
fn handle_message(msg: Message) {
    match msg {
        Message::Quit => {
            println!("Received Quit message. Exiting...");
        }
        Message::Move { x, y } => {
            println!("Moving to position ({}, {})", x, y);
        }
        Message::Write(text) => {
            println!("Writing text: '{}'", text);
        }
        Message::ChangeColor(r, g, b) => {
            println!("Changing color to RGB({}, {}, {})", r, g, b);
        }
    }
}

// Another example with a simple enum
#[derive(Debug)]
enum Coin {
    Penny,
    Nickel,
    Dime,
    Quarter,
}

fn value_in_cents(coin: Coin) -> u8 {
    match coin {
        Coin::Penny => {
            println!("Found a penny!");
            1
        }
        Coin::Nickel => 5,
        Coin::Dime => 10,
        Coin::Quarter => 25,
    }
}

fn main() {
    // Test the message handling
    let messages = [
        Message::Quit,
        Message::Move { x: 10, y: 20 },
        Message::Write(String::from("Hello, Rust!")),
        Message::ChangeColor(255, 128, 0),
    ];

    for msg in messages {
        handle_message(msg);
        println!("---");
    }

    // Test the coin values
    let coins = [Coin::Penny, Coin::Nickel, Coin::Dime, Coin::Quarter];
    
    for coin in coins {
        let value = value_in_cents(coin);
        println!("The value of the coin is: {} cents", value);
    }
}