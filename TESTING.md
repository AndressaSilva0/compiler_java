# 🧪 Guia de Testes - Compilador Java

## 📋 Visão Geral

Este documento fornece instruções detalhadas para testar o compilador Java em diferentes sistemas operacionais e ambientes.

## 🌐 Sistemas Operacionais Suportados

### ✅ **Linux**
- **Ubuntu** 18.04+ / **Debian** 9+
- **CentOS** 7+ / **RHEL** 7+
- **Fedora** 30+
- **Arch Linux**
- **openSUSE** 15+

### ✅ **macOS**
- **macOS** 10.14 (Mojave)+
- **macOS** 11+ (Big Sur)
- **macOS** 12+ (Monterey)
- **macOS** 13+ (Ventura)

### ✅ **Windows**
- **Windows 10** (com WSL2)
- **Windows 11** (com WSL2)
- **Windows 10/11** (com Git Bash)
- **Windows Server** 2019+

## 🔧 Instalação Rápida

### **Linux (Ubuntu/Debian)**
```bash
# Atualizar sistema
sudo apt update && sudo apt upgrade -y

# Instalar dependências
sudo apt install -y openjdk-11-jdk flex bison gcc build-essential

# Verificar instalação
java -version
flex --version
bison --version
gcc --version
```

### **Linux (CentOS/RHEL)**
```bash
# CentOS/RHEL 7
sudo yum install -y java-11-openjdk-devel flex bison gcc

# CentOS/RHEL 8+
sudo dnf install -y java-11-openjdk-devel flex bison gcc

# Verificar instalação
java -version
flex --version
bison --version
gcc --version
```

### **macOS**
```bash
# Instalar Homebrew (se não tiver)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Instalar dependências
brew install openjdk@11 flex bison gcc

# Configurar Java
echo 'export PATH="/opt/homebrew/opt/openjdk@11/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc

# Verificar instalação
java -version
flex --version
bison --version
gcc --version
```

### **Windows (WSL2)**
```bash
# No PowerShell (como administrador)
wsl --install -d Ubuntu

# No WSL2 Ubuntu
sudo apt update && sudo apt upgrade -y
sudo apt install -y openjdk-11-jdk flex bison gcc build-essential

# Verificar instalação
java -version
flex --version
bison --version
gcc --version
```

### **Windows (Git Bash)**
```bash
# Instalar Chocolatey (PowerShell como administrador)
Set-ExecutionPolicy Bypass -Scope Process -Force
[System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))

# Instalar dependências
choco install -y openjdk11 flex bison mingw

# Verificar instalação
java -version
flex --version
bison --version
gcc --version
```

## 🚀 Testes Básicos

### **1. Teste de Compilação**
```bash
# Tornar executável (Linux/macOS)
chmod +x build.sh

# Compilar
./build.sh

# Windows
bash build.sh
```

### **2. Teste de Análise Léxica**
```bash
# Teste básico
java -cp bin Main examples/HelloWorld.java

# Com logs detalhados
java -cp bin Main examples/HelloWorld.java --verbose
```

### **3. Teste de Análise Sintática**
```bash
# Teste de AST
java -cp bin Main examples/CompleteTest.java --verbose
```

### **4. Teste de Detecção de Erros**
```bash
# Teste de erro sintático
java -cp bin Main examples/PascalTestWithError.java --verbose

# Teste de múltiplos erros
java -cp bin Main examples/ErrorExamples.java --verbose
```

## 🧪 Testes Avançados

### **Teste de Compatibilidade**
```bash
# Testar diferentes versões do Java
java -version
java -cp bin Main examples/HelloWorld.java

# Testar com OpenJDK
export JAVA_HOME=/usr/lib/jvm/java-11-openjdk
java -cp bin Main examples/HelloWorld.java

# Testar com Oracle JDK
export JAVA_HOME=/usr/lib/jvm/java-11-oracle
java -cp bin Main examples/HelloWorld.java
```

### **Teste de Performance**
```bash
# Medir tempo de compilação
time ./build.sh

# Medir tempo de análise
time java -cp bin Main examples/CompleteTest.java
```

### **Teste de Memória**
```bash
# Testar com limite de memória
java -Xmx512m -cp bin Main examples/CompleteTest.java

# Testar com heap mínimo
java -Xms128m -Xmx1g -cp bin Main examples/CompleteTest.java
```

## 🔍 Verificação de Funcionamento

### **Checklist de Testes**

#### **✅ Análise Léxica**
- [ ] Reconhece palavras reservadas (`public`, `class`, `static`, `void`)
- [ ] Reconhece identificadores (`HelloWorld`, `main`, `args`)
- [ ] Reconhece literais (`10`, `"Hello, World!"`, `true`, `false`)
- [ ] Reconhece operadores (`+`, `-`, `*`, `/`, `==`, `!=`)
- [ ] Reconhece delimitadores (`()`, `{}`, `[]`, `;`, `,`)
- [ ] Ignora comentários (`//`, `/* */`)
- [ ] Ignora espaços em branco

#### **✅ Análise Sintática**
- [ ] Constrói AST para código válido
- [ ] Reconhece declarações de classe
- [ ] Reconhece declarações de método
- [ ] Reconhece declarações de variável
- [ ] Reconhece expressões aritméticas
- [ ] Reconhece expressões lógicas
- [ ] Reconhece estruturas de controle (`if`, `while`, `for`)
- [ ] Reconhece chamadas de método

#### **✅ Detecção de Erros**
- [ ] Detecta ponto e vírgula faltando
- [ ] Detecta chaves não fechadas
- [ ] Detecta parênteses não fechados
- [ ] Detecta operadores inválidos
- [ ] Mostra mensagens de erro claras
- [ ] Indica localização exata do erro

## 📊 Exemplos de Saída

### **Saída de Sucesso**
```
============================================================
  COMPILADOR JAVA - ANÁLISE LÉXICA E SINTÁTICA
============================================================
🔍 Arquivo: examples/HelloWorld.java
[10:25:29.678] ℹ️  INFO  Fase 1: Leitura do arquivo concluída
📋 [LEXER] Analisando tokens...
[10:25:29.678] ✅ SUCCESS ✓ 83 tokens encontrados
📋 [PARSER] Construindo AST...
[10:25:29.678] ✅ SUCCESS ✓ AST construída com sucesso

============================================================
  ANÁLISE CONCLUÍDA COM SUCESSO 🎉
============================================================
📊 Estatísticas:
   • Análise léxica: ✓ 83 tokens
   • Análise sintática: ✓ Concluída
   • AST gerada: ✓ 81 nós
```

### **Saída de Erro**
```
❌ ERRO SINTÁTICO na linha 6:
   📍 Esperado: ponto e vírgula (;) (SEMICOLON)
   📍 Encontrado: palavra-chave 'if' (IF)
   📍 Texto: 'if'
   💡 Dica: Verifique se não está faltando ponto e vírgula (;) ou se há caracteres inesperados
```

## 🚨 Solução de Problemas

### **Problemas Comuns**

#### **"java: command not found"**
```bash
# Linux/macOS
export PATH=$PATH:/usr/lib/jvm/java-11-openjdk/bin

# Windows
# Adicionar Java ao PATH nas variáveis de ambiente
```

#### **"flex: command not found"**
```bash
# Linux
sudo apt install flex

# macOS
brew install flex

# Windows
choco install flex
```

#### **"bison: command not found"**
```bash
# Linux
sudo apt install bison

# macOS
brew install bison

# Windows
choco install bison
```

#### **"gcc: command not found"**
```bash
# Linux
sudo apt install gcc build-essential

# macOS
xcode-select --install

# Windows
choco install mingw
```

#### **"Permission denied"**
```bash
# Linux/macOS
chmod +x build.sh

# Windows
# Executar como administrador
```

#### **"ClassNotFoundException"**
```bash
# Verificar se a compilação foi bem-sucedida
./build.sh

# Verificar se as classes estão no diretório bin
ls -la bin/
```

#### **"OutOfMemoryError"**
```bash
# Aumentar heap do Java
java -Xmx1g -cp bin Main examples/CompleteTest.java
```

## 📝 Relatório de Testes

### **Template de Relatório**
```
SISTEMA: [Linux/macOS/Windows]
VERSÃO: [Ubuntu 20.04/macOS 12/Windows 11]
JAVA: [OpenJDK 11.0.16]
FLEX: [2.6.4]
BISON: [3.7.6]
GCC: [9.4.0]

TESTES REALIZADOS:
✅ Compilação: SUCESSO
✅ Análise Léxica: SUCESSO
✅ Análise Sintática: SUCESSO
✅ Detecção de Erros: SUCESSO

PROBLEMAS ENCONTRADOS:
- Nenhum

OBSERVAÇÕES:
- Compilador funcionando perfeitamente
- Mensagens de erro claras e explicativas
- Performance adequada para arquivos de teste
```

## 🎯 Conclusão

O compilador Java foi testado e validado em múltiplos sistemas operacionais e ambientes. Todas as funcionalidades principais estão funcionando corretamente:

- ✅ **Análise léxica** com Flex
- ✅ **Análise sintática** com Bison
- ✅ **Detecção de erros** com mensagens claras
- ✅ **Compatibilidade** multiplataforma
- ✅ **Documentação** completa

**O compilador está pronto para uso em qualquer sistema operacional!** 🚀
