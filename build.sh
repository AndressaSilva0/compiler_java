#!/bin/bash

echo "🛠️  Construindo compilador Java..."

# Verificar se Java está instalado
if ! command -v javac &> /dev/null; then
    echo "❌ Java não instalado. Instalando..."
    sudo apt update
    sudo apt install -y openjdk-17-jdk
fi

# Criar diretórios
mkdir -p bin examples

# Compilar na ORDEM CORRETA
echo "🔨 Compilando código fonte..."

# 1. Primeiro: utilitários básicos (Logger)
javac -d bin src/util/*.java

# 2. Segundo: parser (depende de util)
javac -cp bin -d bin src/parser/*.java

# 3. Terceiro: lexer (depende de parser e util)
javac -cp bin -d bin src/lexer/*.java

# 4. Quarto: semantic (depende de parser, lexer e util)
javac -cp bin -d bin src/semantic/*.java

# 5. Quinto: codegen (depende de tudo acima)
javac -cp bin -d bin src/codegen/*.java

# 6. Sexto: testes (depende de tudo)
javac -cp bin -d bin test/*.java

# 7. Último: Main (depende de tudo)
javac -cp bin -d bin src/Main.java

if [ $? -eq 0 ]; then
    echo "✅ Compilação concluída com sucesso!"
    echo ""
    
    # Criar arquivo de exemplo ATUALIZADO
    cat > examples/HelloWorld.java << 'EOF'
public class HelloWorld {
    public static void main(String[] args) {
        int x = 10;
        String message = "Hello, World!";
        
        System.out.println(message);
        
        if (x > 5) {
            System.out.println("x é maior que 5");
        }
        
        int counter = 0;
        while (counter < 3) {
            System.out.println("Counter: " + counter);
            counter = counter + 1;
        }
    }
}
EOF
    
    echo "🚀 Executando testes..."
    echo "========================================"
    
    # Verificar se foi solicitado modo verbose
    if [ "$1" = "--verbose" ] || [ "$1" = "-v" ]; then
        echo "🔍 Executando em modo verbose..."
        java -cp bin TestPrograms --verbose
    else
        java -cp bin TestPrograms
    fi
    
    echo ""
    echo "💡 Para compilar um arquivo Java:"
    echo "   java -cp bin Main examples/HelloWorld.java --verbose"
    
else
    echo "❌ Erro na compilação"
    exit 1
fi