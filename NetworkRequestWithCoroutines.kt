import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun makeNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1000)
        // 返回模拟的网络响应
        "Response from network request: ${Date()}"
    }
}

// 生成随机文件名的函数
fun generateRandomFileName(): String {
    val random = Random()
    val fileName = "NetworkResponse_${random.nextInt(1000000)}.kt"
    return fileName
}

// 保存内容到随机命名文件的函数
suspend fun saveToRandomFile(content: String) {
    val randomFileName = generateRandomFileName()
    val filePath = "/workspace/$randomFileName"
    
    withContext(Dispatchers.IO) {
        File(filePath).writeText(content)
        println("Content saved to: $filePath")
    }
}

// 主函数
fun main() = runBlocking {
    println("Making network request...")
    val response = makeNetworkRequest()
    println("Received response: $response")
    
    println("Saving response to random file...")
    saveToRandomFile(response)
    
    println("Process completed!")
}