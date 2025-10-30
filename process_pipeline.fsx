open System
open System.IO

// Função de pipeline para processar dados
let processPipeline data = 
    data
    |> List.filter (fun x -> x > 0)  // Filtra números positivos
    |> List.map (fun x -> x * x)     // Eleva ao quadrado
    |> List.sort                     // Ordena
    |> List.rev                      // Inverte a ordem
    |> List.truncate 5               // Pega os 5 primeiros elementos

// Função para gerar nome de arquivo aleatório
let generateRandomFileName extension =
    let random = Random()
    let randomPart = random.Next(100000, 999999)
    let timestamp = DateTime.Now.ToString("yyyyMMddHHmmss")
    sprintf "processed_data_%s_%d%s" timestamp randomPart extension

// Função principal para processar e salvar
let processDataAndSave inputList =
    let processedData = processPipeline inputList
    let fileName = generateRandomFileName ".txt"
    let filePath = Path.Combine(Environment.CurrentDirectory, fileName)
    
    let content = 
        processedData 
        |> List.map string 
        |> String.concat "\n"
    
    File.WriteAllText(filePath, content)
    printfn "Dados processados salvos em: %s" filePath
    printfn "Dados originais: %A" inputList
    printfn "Dados processados: %A" processedData
    filePath

// Exemplo de uso
let sampleData = [1; -2; 3; 4; -5; 6; 7; 8; 9; 10; -1; 15; 12]
let savedFilePath = processDataAndSave sampleData