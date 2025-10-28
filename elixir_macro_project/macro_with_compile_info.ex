defmodule CompileInfoMacro do
  @moduledoc """
  A module that defines a macro to print compile-time information
  and save it to a randomly named .ex file.
  """

  defmacro print_and_save_compile_info() do
    # Get compile-time information
    file = __CALLER__.file
    module = __CALLER__.module
    function = __CALLER__.function
    line = __CALLER__.line
    
    # Create compile-time info map
    compile_info = %{
      file: file,
      module: module,
      function: function,
      line: line,
      timestamp: DateTime.utc_now() |> DateTime.to_string(),
      random_id: :rand.uniform(1_000_000)  # Random ID for uniqueness
    }
    
    # Print compile-time information
    IO.puts("Compile-time information:")
    IO.puts("File: #{inspect(compile_info.file)}")
    IO.puts("Module: #{inspect(compile_info.module)}")
    IO.puts("Function: #{inspect(compile_info.function)}")
    IO.puts("Line: #{inspect(compile_info.line)}")
    IO.puts("Timestamp: #{compile_info.timestamp}")
    IO.puts("Random ID: #{compile_info.random_id}")
    
    # Generate random filename
    random_filename = "compile_info_#{compile_info.random_id}_#{:rand.uniform(999)}.ex"
    
    # Convert compile info to Elixir code
    content = """
    # Compile-time information saved at #{compile_info.timestamp}
    # Generated from file: #{compile_info.file}
    # In module: #{inspect(compile_info.module)}
    # At line: #{compile_info.line}
    
    defmodule CompileInfo_#{compile_info.random_id} do
      def get_info do
        %{
          file: #{inspect(compile_info.file)},
          module: #{inspect(compile_info.module)},
          function: #{inspect(compile_info.function)},
          line: #{compile_info.line},
          timestamp: "#{compile_info.timestamp}",
          random_id: #{compile_info.random_id}
        }
      end
    end
    """
    
    # Write to the randomly named file
    File.write!(random_filename, content)
    IO.puts("Compile-time information saved to: #{random_filename}")
    
    # Return the compile info as an AST
    quote do
      unquote(Macro.escape(compile_info))
    end
  end
end

# Example usage
defmodule ExampleModule do
  require CompileInfoMacro
  
  def example_function do
    compile_info = CompileInfoMacro.print_and_save_compile_info()
    compile_info
  end
end