#!/bin/bash
# Script para compilar e rodar o analisador léxico no Linux

echo "🔄 Gerando lexer com Flex..."
flex lexer.l

echo "🔄 Compilando com GCC..."
gcc -o analisador-lex lex.yy.c test.c -lfl

if [ $? -eq 0 ]; then
    echo "✅ Compilação concluída!"
    echo "🚀 Executando analisador no sample.code:"
    ./analisador-lex < sample.code
else
    echo "❌ Erro na compilação"
fi
