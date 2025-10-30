#!/usr/bin/env python3
"""
Demonstração do conceito de pipeline similar ao código F# criado.
Este script simula a funcionalidade do pipeline F# usando Python.
"""

import random
import datetime
import os

def process_pipeline(data):
    """Simula o pipeline F# em Python"""
    # Filtra números positivos
    result = list(filter(lambda x: x > 0, data))
    # Eleva ao quadrado
    result = list(map(lambda x: x * x, result))
    # Ordena
    result = sorted(result)
    # Inverte a ordem
    result = list(reversed(result))
    # Pega os 5 primeiros elementos
    result = result[:5]
    return result

def generate_random_filename(extension):
    """Gera nome de arquivo aleatório similar ao F#"""
    random_part = random.randint(100000, 999999)
    timestamp = datetime.datetime.now().strftime("%Y%m%d%H%M%S")
    return f"processed_data_{timestamp}_{random_part}{extension}"

def process_data_and_save(input_list):
    """Processa os dados e salva em arquivo"""
    processed_data = process_pipeline(input_list)
    filename = generate_random_filename(".txt")
    filepath = os.path.join(os.getcwd(), filename)
    
    content = "\n".join(map(str, processed_data))
    
    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(content)
    
    print(f"Dados processados salvos em: {filepath}")
    print(f"Dados originais: {input_list}")
    print(f"Dados processados: {processed_data}")
    return filepath

# Exemplo de uso
if __name__ == "__main__":
    sample_data = [1, -2, 3, 4, -5, 6, 7, 8, 9, 10, -1, 15, 12]
    saved_file_path = process_data_and_save(sample_data)