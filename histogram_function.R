# Função para gerar um histograma e salvar em um arquivo com nome aleatório
generate_and_save_histogram <- function(data, bins = 30, plot_title = "Histograma", x_label = "Valores", y_label = "Frequência") {
  # Gerar um nome de arquivo aleatório
  random_name <- paste0("histogram_", sample(10000:99999, 1), ".png")
  
  # Abrir um dispositivo PNG para salvar o gráfico
  png(random_name, width = 800, height = 600)
  
  # Gerar o histograma
  hist(data, 
       breaks = bins, 
       main = plot_title, 
       xlab = x_label, 
       ylab = y_label,
       col = "lightblue", 
       border = "black")
  
  # Fechar o dispositivo gráfico
  dev.off()
  
  # Retornar o nome do arquivo salvo
  cat("Histograma salvo como:", random_name, "\n")
  return(random_name)
}

# Exemplo de uso:
# dados <- rnorm(1000)  # Gerar dados de exemplo
# generate_and_save_histogram(dados)