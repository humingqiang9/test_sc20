// Rust Ownership Demo
// This program demonstrates the core ownership concepts in Rust

fn main() {
    // 1. Ownership basics
    println!("=== Ownership Basics ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("{}", s1); // This would cause a compile error!
    println!("s2: {}", s2);

    // 2. Function ownership transfer
    println!("\n=== Function Ownership Transfer ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3 is moved into the function
    // println!("{}", s3); // This would cause a compile error!

    let x = 5;
    make_copy(x); // x is copied (not moved) because i32 implements Copy
    println!("x is still valid after function call: {}", x);

    // 3. Returning values and scope
    println!("\n=== Returning Values ===");
    let s4 = gives_ownership(); // Function gives ownership to s4
    println!("s4: {}", s4);
    
    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5); // s5 is moved to function, s6 gets returned ownership
    println!("s6: {}", s6);

    // 4. References and borrowing
    println!("\n=== References and Borrowing ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // &s7 creates a reference to s7
    println!("The length of '{}' is {}.", s7, len); // s7 is still valid here

    // 5. Mutable references
    println!("\n=== Mutable References ===");
    let mut s8 = String::from("hello");
    println!("Before modification: {}", s8);
    change(&mut s8); // Pass a mutable reference
    println!("After modification: {}", s8);

    // 6. Multiple immutable references or one mutable reference
    println!("\n=== Reference Rules ===");
    let s9 = String::from("hello");
    
    // Multiple immutable references are allowed
    let r1 = &s9;
    let r2 = &s9;
    println!("r1: {}, r2: {}", r1, r2);
    
    // But only one mutable reference is allowed (and no immutable at the same time)
    let r3 = &mut s9;
    // println!("r1: {}", r1); // This would cause a compile error!
    println!("r3: {}", r3);

    // 7. Dangling references prevention
    println!("\n=== Preventing Dangling References ===");
    let reference_to_nothing = dangle();
    println!("Returned reference: {}", reference_to_nothing);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (for types that implement Copy)
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope, but since i32 implements Copy, nothing special happens
}

// Function that gives ownership to the caller
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // Move some_string to the calling function
}

// Function that takes and returns ownership
fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return ownership to the calling function
}

// Function that takes a reference (borrowing)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
    // No need to return s since we didn't take ownership
}

// Function that takes a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
    // some_string is dropped here, but it doesn't take ownership of the original
}

// Function that demonstrates returning a reference properly
fn dangle() -> String {
    let s = String::from("hello");
    // We return the value directly instead of a reference
    // This moves ownership to the caller
    s
    // If we tried to return &s, it would be a dangling reference
    // because s would be dropped when the function ends
}