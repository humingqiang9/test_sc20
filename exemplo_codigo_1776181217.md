# Exemplos de Código em Markdown

Este arquivo contém blocos de código com sintaxe destacada em diversas linguagens.

## Python

```python
def saudacao(nome):
    """Função que retorna uma saudação personalizada."""
    return f"Olá, {nome}! Bem-vindo ao mundo da programação."

# Exemplo de uso
mensagem = saudacao("Maria")
print(mensagem)
```

## JavaScript

```javascript
const calcularFatorial = (n) => {
    if (n <= 1) return 1;
    return n * calcularFatorial(n - 1);
};

console.log(`Fatorial de 5: ${calcularFatorial(5)}`);
```

## Java

```java
public class HelloWorld {
    public static void main(String[] args) {
        System.out.println("Hello, World!");
        
        int[] numeros = {1, 2, 3, 4, 5};
        for (int num : numeros) {
            System.out.println(num * 2);
        }
    }
}
```

## SQL

```sql
SELECT 
    u.nome,
    u.email,
    COUNT(p.id) AS total_pedidos
FROM usuarios u
LEFT JOIN pedidos p ON u.id = p.usuario_id
WHERE u.ativo = TRUE
GROUP BY u.id, u.nome, u.email
ORDER BY total_pedidos DESC;
```

## Bash

```bash
#!/bin/bash

# Script para backup de arquivos
BACKUP_DIR="/backup"
DATA=$(date +%Y%m%d_%H%M%S)

echo "Iniciando backup..."
tar -czf "$BACKUP_DIR/backup_$DATA.tar.gz" /dados importantes/
echo "Backup concluído!"
```

## HTML/CSS

```html
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <style>
        .destaque {
            background-color: #f0f0f0;
            padding: 10px;
            border-radius: 5px;
        }
    </style>
</head>
<body>
    <div class="destaque">
        <h1>Título Destacado</h1>
    </div>
</body>
</html>
```
