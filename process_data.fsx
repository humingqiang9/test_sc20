open System
open System.IO

// Function to process data using pipeline
let processData input =
    input
    |> List.map (fun x -> x * 2)                    // Double each value
    |> List.filter (fun x -> x > 10)               // Keep only values > 10
    |> List.sort                                     // Sort the values
    |> List.rev                                      // Reverse the order
    |> List.map (fun x -> sprintf "Value: %d" x)   // Convert to string format

// Generate a random filename
let generateRandomFileName extension =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = Random()
    let randomString = 
        [| 1..10 |]
        |> Array.map (fun _ -> chars.[random.Next(chars.Length)])
        |> System.String.Concat
    sprintf "/workspace/%s%s" randomString extension

// Main function to process data and save to a file with random name
let processAndSaveData inputData =
    let processedData = processData inputData
    let fileName = generateRandomFileName ".txt"
    
    File.WriteAllLines(fileName, processedData)
    printfn "Data processed and saved to: %s" fileName
    printfn "Original data: %A" inputData
    printfn "Processed data: %A" processedData
    fileName

// Example usage
let sampleData = [1; 3; 5; 6; 8; 10; 12; 15; 18; 20]
let savedFileName = processAndSaveData sampleData

printfn "File saved as: %s" savedFileName