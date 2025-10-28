import random
import string
import os
from datetime import datetime

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"excel_formatter_{random_string}_{timestamp}.vba"

def create_vba_macro_content():
    """Return the VBA macro content for formatting an Excel sheet"""
    return '''Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format an Excel sheet with various formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 96, 146) ' Dark blue background
        .Font.Color = RGB(255, 255, 255)   ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format alternating row colors
    Dim i As Long
    Dim lastRow As Long
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    
    For i = 2 To lastRow
        If i Mod 2 = 0 Then
            ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray for even rows
        Else
            ws.Rows(i).Interior.Color = RGB(255, 255, 255) ' White for odd rows
        End If
    Next i
    
    ' Add borders to all cells with data
    Dim dataRange As Range
    Set dataRange = ws.UsedRange
    With dataRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format the first column as bold
    ws.Columns(1).Font.Bold = True
    
    MsgBox "Excel sheet formatting completed successfully!", vbInformation, "Format Complete"
End Sub'''

def main():
    # Generate a random .vba filename
    random_filename = generate_random_vba_filename()
    
    # Get the VBA macro content
    vba_content = create_vba_macro_content()
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(vba_content)
    
    print(f"Created randomly named VBA file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    main()