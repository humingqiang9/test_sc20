// Rust所有权概念演示

fn main() {
    println!("=== Rust所有权概念演示 ===\n");

    // 1. 基本所有权转移
    println!("1. 基本所有权转移:");
    let s1 = String::from("Hello");
    println!("创建 s1: {}", s1);
    
    let s2 = s1;  // 所有权从s1转移到s2
    // println!("s1: {}", s1);  // 这行会报错，因为s1不再有效
    println!("s2 接收了所有权: {}", s2);
    println!();

    // 2. 函数中的所有权转移
    println!("2. 函数中的所有权转移:");
    let s3 = String::from("World");
    println!("函数调用前 s3: {}", s3);
    
    take_ownership(s3);  // s3的所有权转移到函数中
    // println!("函数调用后 s3: {}", s3);  // 这行会报错
    
    let x = 5;
    println!("函数调用前 x (整数类型): {}", x);
    make_copy(x);  // x是Copy类型，值被复制而非移动
    println!("函数调用后 x: {}", x);  // 这行可以正常运行
    println!();

    // 3. 返回值的所有权转移
    println!("3. 返回值的所有权转移:");
    let s4 = gives_ownership();  // gives_ownership将所有权转移给s4
    println!("gives_ownership返回的值 s4: {}", s4);
    
    let s5 = String::from("Rust");
    println!("s5 创建: {}", s5);
    let s6 = takes_and_gives_back(s5);  // s5的所有权转移给函数，然后返回给s6
    // s5不再有效
    println!("takes_and_gives_back返回的值 s6: {}", s6);
    println!();

    // 4. 引用和借用
    println!("4. 引用和借用:");
    let s7 = String::from("Hello, Rust!");
    let len = calculate_length(&s7);  // 传递s7的引用，不转移所有权
    println!("字符串 '{}' 的长度是: {}", s7, len);  // s7仍然有效
    println!();

    // 5. 可变引用
    println!("5. 可变引用:");
    let mut s8 = String::from("Hello");
    println!("修改前 s8: {}", s8);
    change(&mut s8);  // 传递可变引用
    println!("修改后 s8: {}", s8);
    println!();
}

// 函数获取所有权
fn take_ownership(some_string: String) {
    println!("接收的字符串值: {}", some_string);
    // some_string在这里离开作用域，调用drop函数，内存被释放
}

// Copy类型的值会被复制，不发生所有权转移
fn make_copy(some_integer: i32) {
    println!("接收的整数值: {}", some_integer);
    // some_integer在这里离开作用域，但因为是Copy类型，所以没有问题
}

// 函数返回String，所有权转移给调用者
fn gives_ownership() -> String {
    let some_string = String::from("Hello from function");
    some_string  // 返回some_string，所有权转移给调用者
}

// 函数接收String，然后返回String，所有权先转移进来再转移出去
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回a_string，所有权转移给调用者
}

// 计算字符串长度的函数，接收引用，不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // s是引用，不拥有所有权，所以不会在离开作用域时被清理
}

// 修改字符串的函数，接收可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world!");  // 使用可变引用修改原始值
}