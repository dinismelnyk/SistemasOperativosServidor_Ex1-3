#!/bin/bash

# Pede o ficheiro ao utilizador
read -p "Insere o nome do ficheiro: " file

if [ ! -f "$file" ]; then
    echo "Ficheiro não encontrado!"
    exit 1
fi

# Número de linhas e palavras
echo "Número de linhas:"
wc -l < "$file"

echo "Número de palavras:"
wc -w < "$file"

# Primeiras 5 linhas
echo "Primeiras 5 linhas:"
head -n 5 "$file"

# Linhas que contêm 'erro'
echo "Linhas que contêm 'erro':"
grep -i "erro" "$file"