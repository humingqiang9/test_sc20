import System.Random
import System.IO

-- Gera uma string aleatória para usar como nome do arquivo
generateRandomFilename :: IO String
generateRandomFilename = do
    -- Gera 10 caracteres alfanuméricos aleatórios
    chars <- replicateM 10 (randomRIO ('a', 'z'))
    return ("arquivo_" ++ chars ++ ".txt")

-- Lê a entrada do usuário e salva em um arquivo
main :: IO ()
main = do
    putStrLn "Digite o conteúdo que deseja salvar (digite 'FIM' para encerrar):"
    
    -- Lê as linhas do usuário até digitar 'FIM'
    content <- getContents
    
    -- Remove "FIM" se estiver no final do conteúdo
    let trimmedContent = if take 3 (reverse content) == "MIF"
                        then reverse (drop 3 (reverse content))
                        else content
    
    -- Gera nome aleatório e salva o arquivo
    filename <- generateRandomFilename
    writeFile filename trimmedContent
    
    putStrLn $ "\nConteúdo salvo com sucesso no arquivo: " ++ filename
    putStrLn $ "Tamanho do arquivo: " ++ show (length trimmedContent) ++ " caracteres"
