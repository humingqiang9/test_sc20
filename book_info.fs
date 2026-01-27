module BookInfo

type Book = {
    Title: string
    Author: string
    ISBN: string
    PublishedYear: int
    Price: decimal
    Pages: int
}

// 示例用法
let sampleBook = {
    Title = "F#编程指南"
    Author = "张三"
    ISBN = "978-1234567890"
    PublishedYear = 2024
    Price = 89.50M
    Pages = 350
}