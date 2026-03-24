#!/bin/bash

# Pede diretório ao utilizador
read -p "Introduz o caminho do diretório: " dir

# Verifica se existe
if [ ! -d "$dir" ]; then
    echo "Diretório inválido!"
    exit 1
fi

# Navega até ao diretório
cd "$dir"

# Lista conteúdo
echo "Conteúdo do diretório:"
ls -la

# Cria pasta backup (se não existir)
mkdir -p backup

# Move ficheiros .txt
mv *.txt backup 2>/dev/null

echo "Ficheiros .txt movidos para /backup"