# Macro em Crystal para gerar métodos dinamicamente
# Este macro cria métodos baseados em um array de nomes fornecidos

macro define_methods(method_names)
  {% for name in method_names %}
    def {{name.id}}
      puts "Método {{name}} foi chamado!"
    end
  {% end %}
end

# Usando o macro para definir métodos dinamicamente
define_methods([foo, bar, baz])

# Exemplo de uso dos métodos gerados
puts "Testando os métodos gerados pelo macro:"
foo
bar
baz

# Macro mais simples que cria métodos com parâmetros
macro define_simple_param_method(name, param_name, param_type)
  def {{name.id}}({{param_name.id}} : {{param_type.id}})
    puts "Chamando {{name}} com parâmetro: {{param_name}}=#{{{param_name}}}"
  end
end

# Exemplo de uso do macro simples
define_simple_param_method(greet, name, String)
define_simple_param_method(double, value, Int32)

puts "\nTestando os métodos com parâmetros:"
greet("Crystal")
double(5)