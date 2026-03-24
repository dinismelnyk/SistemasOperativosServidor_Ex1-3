#!/bin/bash

# Pede o nome do ficheiro
read -p "Nome do ficheiro para guardar os processos: " filename

# Lista processos e guarda
ps aux > "$filename"

echo "Lista de processos guardada em: $filename"