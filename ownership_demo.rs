// Rust所有权概念演示

fn main() {
    // 1. 基本所有权示例
    println!("=== 基本所有权示例 ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1);  // 这行会报错，因为s1不再有效
    println!("s2 = {}", s2);

    // 2. 函数参数的所有权转移
    println!("\n=== 函数参数的所有权转移 ===");
    let s3 = String::from("world");
    takes_ownership(s3);  // s3的所有权转移到函数内部
    // println!("{}", s3);  // 这行会报错，因为s3不再有效

    let x = 5;
    makes_copy(x);  // x是基本类型，实现Copy trait，所以不会转移所有权
    println!("x is still valid: {}", x);  // 这行可以正常运行

    // 3. 返回值的所有权转移
    println!("\n=== 返回值的所有权转移 ===");
    let s4 = gives_ownership();  // 函数返回值的所有权转移给s4
    let s5 = String::from("rust");
    let s6 = takes_and_gives_back(s5);  // 所有权转移给函数，然后又返回
    println!("s4 = {}, s6 = {}", s4, s6);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // 传递引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len);

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8);  // 传递可变引用
    println!("After change: {}", s8);

    // 6. 悬垂引用示例（注释掉，因为这会导致编译错误）
    // println!("\n=== 悬垂引用（编译错误）===");
    // let reference_to_nothing = dangle();  // 这会报错
}

// 函数获取所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，值被丢弃
}

// 函数接收Copy类型的值（不会转移所有权）
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为i32实现了Copy trait，所以只是复制
}

// 函数返回值，转移所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string  // 返回值，所有权转移给调用者
}

// 函数接收所有权并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回所有权给调用者
}

// 使用引用计算长度，不转移所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // 通过引用访问值，不获取所有权
}  // 引用s在此处离开作用域，但不释放引用的值

// 使用可变引用修改字符串
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}

// 尝试返回悬垂引用（这会导致编译错误）
// fn dangle() -> &String {  // 编译错误：缺少生命周期说明符
//     let s = String::from("hello");
//     &s  // s离开作用域，值被丢弃，返回的引用将指向无效内存
// }

// 正确的返回字符串的方式
fn no_dangle() -> String {
    let s = String::from("hello");
    s  // 返回值的所有权，而不是引用
}