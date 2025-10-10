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

# Compilar
echo "🔨 Compilando código fonte..."
javac -cp bin -d bin src/util/*.java
javac -cp bin -d bin src/parser/*.java
javac -cp bin -d bin src/lexer/*.java
javac -cp bin -d bin src/semantic/*.java
javac -cp bin -d bin src/codegen/*.java
javac -cp bin -d bin test/*.java
javac -cp bin -d bin src/Main.java

if [ $? -eq 0 ]; then
    echo "✅ Compilação concluída com sucesso!"
    echo ""
    
    # Criar arquivo de exemplo
    cat > examples/HelloWorld.java << 'EOF'
public class HelloWorld {
    public static void main(String[] args) {
        int x = 10;
        String message = "Hello, World!";
        
        System.out.println(message);
        
        if (x > 5) {
            System.out.println("x é maior que 5");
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