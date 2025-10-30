import kotlinx.coroutines.*
import java.io.File
import java.util.*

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

// 模拟网络请求的函数（因为实际网络请求需要网络库）
suspend fun makeNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1000)
        // 返回模拟的网络响应，模拟一个实际的API响应
        """
            // Generated at: ${java.util.Date()}
            // Simulated network response
            data class ApiResponse(
                val status: String = "success",
                val code: Int = 200,
                val message: String = "Request completed successfully",
                val timestamp: Long = System.currentTimeMillis()
            )
            
            fun main() {
                val response = ApiResponse()
                println("API Response: \${response}")
            }
        """.trimIndent()
    }
}

// 主函数
fun main() = runBlocking {
    println("Making network request...")
    val response = makeNetworkRequest()
    println("Received response")
    
    println("Saving response to random file...")
    saveToRandomFile(response)
    
    println("Process completed!")
}