#!/bin/bash

# Função para verificar se um número é par
eh_par() {
    local numero=$1
    
    # Verifica se o número é par usando o operador de módulo
    if [ $((numero % 2)) -eq 0 ]; then
        return 0  # Retorna 0 (verdadeiro) se for par
    else
        return 1  # Retorna 1 (falso) se for ímpar
    fi
}

# Exemplo de uso:
if [ $# -eq 1 ]; then
    if eh_par $1; then
        echo "$1 é par"
    else
        echo "$1 é ímpar"
    fi
else
    echo "Uso: $0 <número>"
    echo "Exemplo: $0 4"
fi