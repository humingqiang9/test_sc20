fn main() {
    // 基本所有权示例
    println!("=== 基本所有权示例 ===");
    
    // 创建一个字符串
    let s1 = String::from("hello");
    println!("s1: {}", s1);
    
    // 将s1的所有权移动到s2
    let s2 = s1;  // s1的所有权被移动到s2，s1不再有效
    println!("s2: {}", s2);
    // println!("s1: {}", s1); // 这行会报错，因为s1的所有权已经被移动
    
    // 函数所有权示例
    println!("\n=== 函数所有权示例 ===");
    let s3 = String::from("world");
    println!("s3 before function call: {}", s3);
    
    take_ownership(s3); // s3的所有权被移动到函数中
    // println!("s3 after function call: {}", s3); // 这行会报错
    
    // 返回值的所有权
    println!("\n=== 返回值的所有权 ===");
    let s4 = gives_ownership(); // 函数返回值的所有权被移动到s4
    println!("s4 after function returns: {}", s4);
    
    // 引用和借用示例
    println!("\n=== 引用和借用示例 ===");
    let s5 = String::from("hello");
    let len = calculate_length(&s5); // 传递s5的引用而不是移动所有权
    println!("The length of '{}' is {}.", s5, len); // s5仍然有效
    
    // 可变引用示例
    println!("\n=== 可变引用示例 ===");
    let mut s6 = String::from("hello");
    println!("s6 before mutation: {}", s6);
    change(&mut s6); // 传递可变引用
    println!("s6 after mutation: {}", s6);
    
    // 借用规则：同一时间只能有一个可变引用或多个不可变引用
    println!("\n=== 借用规则示例 ===");
    let mut s7 = String::from("hello");
    {
        let r1 = &mut s7; // 可变借用
        println!("r1: {}", r1);
    } // r1在这里离开作用域，所以我们可以创建新的引用
    
    let r2 = &s7; // 不可变借用
    let r3 = &s7; // 另一个不可变借用
    println!("r2: {}, r3: {}", r2, r3);
}

// 函数获取所有权
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // 函数结束时，some_string被丢弃
}

// 函数返回所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // 返回值的所有权被移动到调用者
}

// 函数借用（不获取所有权）
fn calculate_length(s: &String) -> usize {
    s.len() // 使用引用，不获取所有权
} // s离开作用域，但不丢弃引用的数据

// 函数修改可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}