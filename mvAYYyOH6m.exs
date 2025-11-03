defmodule ExemploConcorrenciaAvancada do
  # Exemplo de Task para concorrência
  def exemplo_task do
    tasks = Enum.map(1..3, fn i ->
      Task.async(fn ->
        Process.sleep(Enum.random(500..1500))
        IO.puts("Task #{i} concluída")
        {:resultado, i, :ok}
      end)
    end)
    
    resultados = Task.await_many(tasks)
    IO.inspect(resultados, label: "Resultados das tasks")
  end

  # Exemplo de GenServer para gerenciamento de estado concorrente
  defmodule ContadorGenServer do
    use GenServer

    def start_link(contador_inicial \\ 0) do
      GenServer.start_link(__MODULE__, contador_inicial, name: __MODULE__)
    end

    def init(contador) do
      {:ok, contador}
    end

    def incrementar(valor \\ 1) do
      GenServer.call(__MODULE__, {:incrementar, valor})
    end

    def get_valor do
      GenServer.call(__MODULE__, :get_valor)
    end

    def handle_call({:incrementar, valor}, _from, contador) do
      {:reply, contador + valor, contador + valor}
    end

    def handle_call(:get_valor, _from, contador) do
      {:reply, contador, contador}
    end
  end

  def exemplo_genserver do
    # Iniciando o GenServer
    {:ok, _pid} = ContadorGenServer.start_link(0)
    
    # Criando processos concorrentes que usam o GenServer
    1..5 |> Enum.each(fn(_) ->
      spawn(fn -> 
        novo_valor = ContadorGenServer.incrementar(1)
        IO.puts("Novo valor do contador: #{novo_valor}")
      end)
    end)
    
    # Aguardando um pouco
    Process.sleep(200)
    
    # Obtendo o valor final
    valor_final = ContadorGenServer.get_valor()
    IO.puts("Valor final do contador GenServer: #{valor_final}")
  end

  def executar_exemplos_avancados do
    IO.puts("=== Exemplo de Task ===")
    exemplo_task()
    
    IO.puts("\n=== Exemplo de GenServer ===")
    exemplo_genserver()
  end
end

ExemploConcorrenciaAvancada.executar_exemplos_avancados()
