# Test file to demonstrate the compile-time info macro

# First, let's require the macro module
Code.require_file("macro_with_compile_info.ex", __DIR__)

# Using the macro in a module
defmodule TestModule do
  require CompileInfoMacro

  def test_function do
    IO.puts("\n--- Calling macro inside test_function ---")
    compile_info = CompileInfoMacro.print_and_save_compile_info()
    IO.puts("Macro returned: #{inspect(compile_info)}")
  end

  def another_test do
    IO.puts("\n--- Calling macro inside another_test ---")
    CompileInfoMacro.print_and_save_compile_info()
  end
end

# Call the functions to trigger the macro
IO.puts("=== Testing the compile-time info macro ===")
TestModule.test_function()
TestModule.another_test()

# List the generated files
generated_files = Path.wildcard("compile_info_*.ex")
IO.puts("\nGenerated files:")
Enum.each(generated_files, fn file -> 
  IO.puts("- #{file}")
end)