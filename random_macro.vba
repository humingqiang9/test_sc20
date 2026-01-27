Option Explicit

' 主程序：使用循环填充Excel单元格
Sub FillCellsWithLoop()
    Dim ws As Worksheet
    Dim i As Integer
    Dim startRow As Integer
    Dim endRow As Integer
    Dim randomFileName As String
    
    ' 设置工作表（当前活动工作表）
    Set ws = ActiveSheet
    
    ' 设置填充范围
    startRow = 1
    endRow = 100
    
    ' 清除原有内容
    ws.Range("A1:C" & endRow).ClearContents
    
    ' 使用循环填充数据
    For i = startRow To endRow
        ' 填充列A：序号
        ws.Cells(i, 1).Value = i
        
        ' 填充列B：序号的平方
        ws.Cells(i, 2).Value = i * i
        
        ' 填充列C：序号的立方
        ws.Cells(i, 3).Value = i * i * i
    Next i
    
    ' 添加格式化
    With ws.Range("A1:C1")
        .Font.Bold = True
        .Interior.Color = RGB(200, 200, 255)
        .HorizontalAlignment = xlCenter
    End With
    
    ' 自动调整列宽
    ws.Columns("A:C").AutoFit
    
    ' 显示完成消息
    MsgBox "数据填充完成！共填充 " & (endRow - startRow + 1) & " 行数据。", vbInformation, "完成"
    
    ' 生成随机文件名并保存
    randomFileName = GenerateRandomFileName()
    SaveMacroToFile randomFileName
End Sub

' 生成随机文件名函数
Function GenerateRandomFileName() As String
    Dim randomNumber As Long
    Dim timestamp As String
    Dim baseName As String
    
    ' 生成随机数（基于时间）
    Randomize Timer
    randomNumber = Int((9999 - 1000 + 1) * Rnd + 1000)
    
    ' 获取当前时间戳（年月日时分秒）
    timestamp = Format(Now, "yyyyMMdd_HHmmss")
    
    ' 组合文件名
    baseName = "Macro_" & timestamp & "_" & randomNumber
    GenerateRandomFileName = baseName
End Function

' 将当前工作簿保存为VBA宏文件
Sub SaveMacroToFile(fileName As String)
    Dim savePath As String
    Dim fullFilePath As String
    
    ' 获取当前工作簿路径
    savePath = ThisWorkbook.Path
    If savePath = "" Then
        savePath = Environ("USERPROFILE") & "\Desktop"
    End If
    
    ' 构建完整文件路径
    fullFilePath = savePath & "\" & fileName & ".vba"
    
    ' 注意：.vba文件通常包含VBA代码文本
    ' 如果要保存为Excel启用宏的工作簿，应该使用.xlsm格式
    ' 这里我们创建一个包含VBA代码的文本文件作为示例
    
    ' 创建VBA模块内容
    Dim vbaContent As String
    vbaContent = "Attribute VB_Name = """ & fileName & """" & vbCrLf
    vbaContent = vbaContent & "Option Explicit" & vbCrLf & vbCrLf
    vbaContent = vbaContent & "' 自动生成的VBA宏" & vbCrLf
    vbaContent = vbaContent & "' 创建时间: " & Now & vbCrLf & vbCrLf
    vbaContent = vbaContent & "Sub AutoFillData()" & vbCrLf
    vbaContent = vbaContent & "    Dim ws As Worksheet" & vbCrLf
    vbaContent = vbaContent & "    Dim i As Integer" & vbCrLf & vbCrLf
    vbaContent = vbaContent & "    Set ws = ActiveSheet" & vbCrLf & vbCrLf
    vbaContent = vbaContent & "    ' 填充1到100的数据" & vbCrLf
    vbaContent = vbaContent & "    For i = 1 To 100" & vbCrLf
    vbaContent = vbaContent & "        ws.Cells(i, 1).Value = i" & vbCrLf
    vbaContent = vbaContent & "        ws.Cells(i, 2).Value = i * i" & vbCrLf
    vbaContent = vbaContent & "        ws.Cells(i, 3).Value = i * i * i" & vbCrLf
    vbaContent = vbaContent & "    Next i" & vbCrLf & vbCrLf
    vbaContent = vbaContent & "    MsgBox ""数据填充完成！"" & vbCrLf
    vbaContent = vbaContent & "End Sub" & vbCrLf
    
    ' 写入文件
    Dim fileNum As Integer
    fileNum = FreeFile
    
    Open fullFilePath For Output As #fileNum
    Print #fileNum, vbaContent
    Close #fileNum
    
    MsgBox "VBA代码已保存到：" & vbCrLf & fullFilePath, vbInformation, "保存成功"
End Sub

' 测试程序
Sub TestAll()
    Call FillCellsWithLoop
End Sub