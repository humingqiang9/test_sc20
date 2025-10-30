Attribute VB_Name = "SaveRandomName"
Sub SaveDataWithRandomName()
    ' Declaração de variáveis
    Dim dados As Variant
    Dim ultimaLinha As Long
    Dim ultimaColuna As Long
    Dim i As Long, j As Long
    Dim nomeArquivo As String
    Dim caminhoArquivo As String
    
    ' Obter os dados da planilha ativa
    With ActiveSheet
        ultimaLinha = .Cells(.Rows.Count, 1).End(xlUp).Row
        ultimaColuna = .Cells(1, .Columns.Count).End(xlToLeft).Column
        
        ' Armazenar dados em um array
        dados = .Range(.Cells(1, 1), .Cells(ultimaLinha, ultimaColuna)).Value
    End With
    
    ' Gerar nome aleatório para o arquivo
    Randomize
    nomeArquivo = "Dados_" & Format(Now, "yyyymmdd_hhmmss") & "_" & Int(Rnd() * 10000) & ".xlsx"
    caminhoArquivo = ThisWorkbook.Path & "\" & nomeArquivo
    
    ' Criar novo workbook e colar os dados
    Dim novoWb As Workbook
    Set novoWb = Workbooks.Add
    
    ' Colar os dados no novo workbook
    For i = 1 To UBound(dados, 1)
        For j = 1 To UBound(dados, 2)
            novoWb.Sheets(1).Cells(i, j).Value = dados(i, j)
        Next j
    Next i
    
    ' Salvar o novo workbook com o nome aleatório
    novoWb.SaveAs Filename:=caminhoArquivo
    novoWb.Close SaveChanges:=False
    
    ' Mostrar mensagem de confirmação
    MsgBox "Dados salvos com sucesso em: " & nomeArquivo
End Sub