#!/bin/bash

echo "🛠️  Construindo compilador Java..."

# Verificar se Java está instalado
if ! command -v javac &> /dev/null; then
    echo "❌ Java não instalado. Instalando..."
    sudo apt update
    sudo apt install -y openjdk-17-jdk
fi

# Criar diretório bin se não existir
mkdir -p bin

# Compilar
echo "🔨 Compilando código fonte..."
# Compilar primeiro os pacotes base com classpath correto
javac -cp bin -d bin src/util/*.java
javac -cp bin -d bin src/parser/*.java
javac -cp bin -d bin src/lexer/*.java
javac -cp bin -d bin src/semantic/*.java
javac -cp bin -d bin src/codegen/*.java
# Compilar os testes por último
javac -cp bin -d bin test/*.java

if [ $? -eq 0 ]; then
    echo "✅ Compilação concluída com sucesso!"
    echo ""
echo "🚀 Executando testes..."
echo "========================================"

# Verificar se foi solicitado modo verbose
if [ "$1" = "--verbose" ] || [ "$1" = "-v" ]; then
    echo "🔍 Executando em modo verbose..."
    java -cp bin TestPrograms --verbose
else
    java -cp bin TestPrograms
fi
else
    echo "❌ Erro na compilação"
    exit 1
fi