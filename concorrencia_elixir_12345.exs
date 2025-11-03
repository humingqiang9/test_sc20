# Exemplo de concorrência com processos em Elixir
# Arquivo: concorrencia_elixir_12345.exs

defmodule ConcorrenciaEx do
  # Função para demonstrar criação de processos com spawn
  def exemplo_spawn do
    # Função anônima que será executada em um novo processo
    pid = spawn(fn -> 
      receive do
        {:msg, conteudo} -> 
          IO.puts("Recebido: #{conteudo}")
      end
    end)
    
    # Enviando mensagem para o processo
    send(pid, {:msg, "Olá do processo principal!"})
  end

  # Função para demonstrar múltiplos processos concorrentes
  def exemplo_multiplos_processos do
    # Lista de tarefas para serem executadas concorrentemente
    tarefas = ["Tarefa 1", "Tarefa 2", "Tarefa 3", "Tarefa 4", "Tarefa 5"]
    
    # Iniciando múltiplos processos
    pids = Enum.map(tarefas, fn tarefa ->
      spawn(fn -> 
        # Simulando trabalho com sleep
        Process.sleep(Enum.random(100..1000))
        IO.puts("Processo #{inspect(self())} completou: #{tarefa}")
      end)
    end)
    
    # Aguardando todos os processos terminarem
    Enum.each(pids, fn pid -> 
      ref = Process.monitor(pid)
      receive do
        {:DOWN, ^ref, :process, ^pid, _reason} -> :ok
      end
    end)
  end

  # Função para demonstrar processos com retorno de valores
  def exemplo_retorno_valores do
    # Criando processo que calcula um valor e envia de volta
    parent = self()
    
    spawn(fn -> 
      # Simulando cálculo
      resultado = Enum.reduce(1..1000, 0, &(&1 + &2))
      send(parent, {:resultado, self(), resultado})
    end)
    
    # Recebendo o resultado
    receive do
      {:resultado, pid, valor} -> 
        IO.puts("Resultado recebido do processo #{inspect(pid)}: #{valor}")
    end
  end

  # Função para demonstrar uso de Agent para estado compartilhado
  def exemplo_agent do
    # Criando um agente para manter estado
    {:ok, pid} = Agent.start_link(fn -> 0 end, name: :contador)
    
    # Criando processos concorrentes que incrementam o contador
    1..5 |> Enum.each(fn(_) ->
      spawn(fn -> 
        Agent.update(:contador, &(&1 + 1))
        IO.puts("Contador atualizado por #{inspect(self())}")
      end)
    end)
    
    # Aguardando um tempo para garantir que as atualizações sejam feitas
    Process.sleep(100)
    
    # Lendo o valor final
    valor_final = Agent.get(:contador, &(&1))
    IO.puts("Valor final do contador: #{valor_final}")
    
    # Parando o agente
    Agent.stop(:contador)
  end

  # Função principal para executar todos os exemplos
  def executar_todos_exemplos do
    IO.puts("=== Exemplo de Spawn ===")
    exemplo_spawn()
    
    IO.puts("\n=== Exemplo de Múltiplos Processos ===")
    exemplo_multiplos_processos()
    
    IO.puts("\n=== Exemplo de Retorno de Valores ===")
    exemplo_retorno_valores()
    
    IO.puts("\n=== Exemplo de Agent ===")
    exemplo_agent()
    
    IO.puts("\nTodos os exemplos de concorrência foram executados!")
  end
end

# Executando os exemplos
ConcorrenciaEx.executar_todos_exemplos()