// Rust所有权概念演示

fn main() {
    // 1. 基本所有权示例
    println!("=== 基本所有权示例 ===");
    {
        let s = String::from("hello"); // s 获得所有权
        println!("s = {}", s);
        // s 在这里离开作用域，其值被丢弃(drop)
    } // s 的内存被自动释放

    // 2. 移动语义 (Move)
    println!("\n=== 移动语义示例 ===");
    {
        let s1 = String::from("hello");
        let s2 = s1; // s1 的所有权被移动到 s2，s1 不再有效
        // println!("{}", s1); // 这行如果取消注释会报错，因为 s1 已经被移动
        println!("s2 = {}", s2);
    }

    // 3. 克隆 (Clone)
    println!("\n=== 克隆示例 ===");
    {
        let s1 = String::from("hello");
        let s2 = s1.clone(); // 创建深拷贝
        println!("s1 = {}, s2 = {}", s1, s2); // 两个变量都有效
    }

    // 4. 函数中的所有权
    println!("\n=== 函数中的所有权示例 ===");
    {
        let s = String::from("hello");
        takes_ownership(s); // s 的所有权被转移到函数内
        // println!("{}", s); // 这里不能再使用 s，因为它已经被移动

        let x = 5;
        makes_copy(x); // i32 实现了 Copy trait，所以这里是复制而不是移动
        println!("x is still available: {}", x); // x 仍然可用
    }

    // 5. 返回值和作用域
    println!("\n=== 返回值和作用域示例 ===");
    {
        let s1 = gives_ownership(); // 函数返回值的所有权被移动给 s1
        let s2 = String::from("hello");
        let s3 = takes_and_gives_back(s2); // s2 的所有权被移动到函数，然后返回值的所有权移动给 s3
        // s2 在这里不再有效，因为它已经被移动
        println!("s1 = {}, s3 = {}", s1, s3);
    }

    // 6. 引用和借用
    println!("\n=== 引用和借用示例 ===");
    {
        let s1 = String::from("hello");
        let len = calculate_length(&s1); // 传递 s1 的引用，不转移所有权
        println!("The length of '{}' is {}.", s1, len); // s1 仍然有效
    }

    // 7. 可变引用
    println!("\n=== 可变引用示例 ===");
    {
        let mut s = String::from("hello");
        println!("Before change: {}", s);
        change(&mut s); // 传递可变引用
        println!("After change: {}", s);
    }
}

// 函数获取所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string 在这里离开作用域，其内存被释放
}

// 函数进行复制 (Copy trait)
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer 在这里离开作用域，但因为 i32 实现了 Copy trait，所以只是复制
}

// 函数返回所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string // 返回值的所有权被移动到调用者
}

// 函数接收和返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 返回参数的所有权给调用者
}

// 使用引用，不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len() // 通过引用访问，不获取所有权
} // s 是引用，不拥有值，所以不释放任何内存

// 使用可变引用修改值
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}