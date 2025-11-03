# Macro simples em Crystal para gerar métodos
macro create_getter(name, value)
  def {{name.id}}
    {{value}}
  end
end

# Criando métodos usando o macro
create_getter(get_name, "Crystal")
create_getter(get_version, 1.18)
create_getter(is_awesome, true)

# Testando os métodos gerados
puts "Nome: #{get_name}"
puts "Versão: #{get_version}"
puts "É incrível? #{is_awesome}"