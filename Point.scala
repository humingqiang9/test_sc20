// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointApp extends App {
  // 创建一个坐标点实例
  val point = Point(3.5, 7.2)
  
  // 生成随机文件名
  import java.io.PrintWriter
  import java.util.UUID
  
  val randomFileName = s"point_${UUID.randomUUID().toString.substring(0, 8)}.scala"
  val filePath = s"/workspace/$randomFileName"
  
  // 将样例类定义写入随机命名的文件中
  val writer = new PrintWriter(filePath)
  writer.write(
    s"""// 随机生成的坐标点文件
       |case class Point(x: Double, y: Double) {
       |  override def toString: String = s"Point($$x, $$y)"
       |}
       |
       |// 示例点实例
       |val point = Point(${point.x}, ${point.y})
       |
       |println(point)
       |""".stripMargin
  )
  writer.close()
  
  println(s"坐标点已保存到文件: $filePath")
  println(s"坐标点内容: $point")
}