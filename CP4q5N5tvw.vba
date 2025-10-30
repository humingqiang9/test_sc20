' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 255) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White font
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format the first column as date if it contains dates
    Dim i As Long
    For i = 1 To ws.UsedRange.Rows.Count
        If IsDate(ws.Cells(i, 1).Value) Then
            ws.Columns(1).NumberFormat = "mm/dd/yyyy"
            Exit For
        End If
    Next i
    
    ' Alternate row coloring for better readability
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = ws.UsedRange.Rows.Count
    lastCol = ws.UsedRange.Columns.Count
    
    Dim r As Long
    For r = 2 To lastRow Step 2
        ws.Range(ws.Cells(r, 1), ws.Cells(r, lastCol)).Interior.Color = RGB(240, 240, 240) ' Light gray
    Next r
    
    ' Adjust row height
    ws.Rows.RowHeight = 18
    
    MsgBox "Excel sheet formatting completed successfully!", vbInformation
End Sub

' Optional: A subroutine to run the formatting automatically when opening the workbook
Sub Auto_Open()
    FormatExcelSheet
End Sub