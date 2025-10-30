# Função F# com Pipeline para Processamento de Dados

Este repositório contém uma função F# que demonstra o uso de pipeline para processamento de dados, com salvamento em arquivo com nome aleatório.

## Descrição do Código

O arquivo `process_pipeline.fsx` contém:

1. Uma função `processPipeline` que usa operadores de pipeline (`|>`) para:
   - Filtrar números positivos
   - Elevar ao quadrado
   - Ordenar
   - Inverter a ordem
   - Pegar os 5 primeiros elementos

2. Uma função `generateRandomFileName` que cria nomes de arquivo aleatórios baseados em timestamp e número aleatório

3. Uma função `processDataAndSave` que processa os dados e salva em arquivo

4. Um exemplo de uso com dados de amostra

## Como Executar

Para executar este código, você precisa ter o .NET SDK instalado com suporte a F#.

```bash
dotnet fsi process_pipeline.fsx
```

Ou crie um projeto F#:

```bash
dotnet new console -lang F# -n ProcessPipeline
cd ProcessPipeline
# Copie o conteúdo de process_pipeline.fsx para Program.fs
dotnet run
```

## Funcionalidades Demonstradas

- Uso de operadores de pipeline F# (`|>`)
- Funções de ordem superior (`List.filter`, `List.map`, etc.)
- Geração de nomes de arquivo aleatórios
- Leitura e escrita de arquivos
- Manipulação de listas F#