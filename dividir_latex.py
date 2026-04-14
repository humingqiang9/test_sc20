#!/usr/bin/env python3
import re
import random
import string
import sys

def gerar_nome_aleatorio(extensao=".txt"):
    """Gera um nome de arquivo aleatório."""
    letras = string.ascii_lowercase + string.digits
    nome = ''.join(random.choices(letras, k=10))
    return f"{nome}{extensao}"

def dividir_latex(arquivo_entrada):
    """Lê um documento LaTeX e divide em seções e subseções."""
    with open(arquivo_entrada, 'r', encoding='utf-8') as f:
        conteudo = f.read()
    
    # Padrões para encontrar seções e subseções
    padrao_secao = r'\\section\{([^}]+)\}'
    padrao_subsecao = r'\\subsection\{([^}]+)\}'
    
    secoes = []
    subsecoes = []
    
    # Encontrar todas as seções
    for match in re.finditer(padrao_secao, conteudo):
        nome_secao = match.group(1)
        posicao = match.start()
        secoes.append({'nome': nome_secao, 'posicao': posicao, 'tipo': 'section'})
    
    # Encontrar todas as subseções
    for match in re.finditer(padrao_subsecao, conteudo):
        nome_subsecao = match.group(1)
        posicao = match.start()
        subsecoes.append({'nome': nome_subsecao, 'posicao': posicao, 'tipo': 'subsection'})
    
    return secoes, subsecoes

def main():
    if len(sys.argv) < 2:
        print("Uso: python dividir_latex.py <arquivo.tex>")
        sys.exit(1)
    
    arquivo_entrada = sys.argv[1]
    
    try:
        secoes, subsecoes = dividir_latex(arquivo_entrada)
        
        # Gerar nome aleatório para o arquivo de saída
        nome_saida = gerar_nome_aleatorio(".txt")
        
        with open(nome_saida, 'w', encoding='utf-8') as f:
            f.write("=" * 60 + "\n")
            f.write("SEÇÕES E SUBSEÇÕES DO DOCUMENTO LATEX\n")
            f.write("=" * 60 + "\n\n")
            
            f.write(f"Arquivo de origem: {arquivo_entrada}\n")
            f.write(f"Arquivo de saída: {nome_saida}\n\n")
            
            f.write("-" * 60 + "\n")
            f.write("SEÇÕES:\n")
            f.write("-" * 60 + "\n")
            for i, secao in enumerate(secoes, 1):
                f.write(f"{i}. {secao['nome']}\n")
            
            f.write("\n")
            f.write("-" * 60 + "\n")
            f.write("SUBSEÇÕES:\n")
            f.write("-" * 60 + "\n")
            for i, subsecao in enumerate(subsecoes, 1):
                f.write(f"{i}. {subsecao['nome']}\n")
            
            f.write("\n")
            f.write("=" * 60 + "\n")
            f.write(f"Total: {len(secoes)} seção(ões) e {len(subsecoes)} subseção(ões)\n")
            f.write("=" * 60 + "\n")
        
        print(f"Documento dividido com sucesso!")
        print(f"Seções encontradas: {len(secoes)}")
        print(f"Subseções encontradas: {len(subsecoes)}")
        print(f"Arquivo salvo como: {nome_saida}")
        
    except FileNotFoundError:
        print(f"Erro: Arquivo '{arquivo_entrada}' não encontrado.")
        sys.exit(1)
    except Exception as e:
        print(f"Erro: {e}")
        sys.exit(1)

if __name__ == "__main__":
    main()
