open System

// Función que demuestra el uso de Option en F# para manejar valores nulos
let tryParseInt (input: string) : int option =
    match Int32.TryParse(input) with
    | true, value -> Some value
    | false, _ -> None

// Ejemplo de uso de Option
let demonstrateOption () =
    let values = ["42"; "hello"; null; "100"; ""]
    
    for value in values do
        let result = tryParseInt value
        match result with
        | Some x -> printfn "\"%s\" se parseó correctamente a %d" value x
        | None -> printfn "\"%s\" no se pudo parsear (valor nulo o inválido)" (if isNull value then "<null>" else value)

// Función que retorna Option para evitar null
let findUser (userId: int) : string option =
    match userId with
    | 1 -> Some "Alice"
    | 2 -> Some "Bob"
    | _ -> None

// Usando combinadores de Option
let processUserData () =
    let user1 = findUser 1
    let user2 = findUser 3
    
    let greeting1 = user1 |> Option.map (fun name -> sprintf "Hola, %s!" name) |> Option.defaultValue "Usuario no encontrado"
    let greeting2 = user2 |> Option.map (fun name -> sprintf "Hola, %s!" name) |> Option.defaultValue "Usuario no encontrado"
    
    printfn "%s" greeting1
    printfn "%s" greeting2

[<EntryPoint>]
let main argv =
    printfn "=== Demostración de Option en F# ===\n"
    demonstrateOption ()
    printfn "\n=== Búsqueda de usuarios ===\n"
    processUserData ()
    printfn "\nPresiona cualquier tecla para salir..."
    Console.ReadKey() |> ignore
    0
