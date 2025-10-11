# Compilador Java Educacional

## 📋 Visão Geral

Este é um compilador Java educacional desenvolvido para demonstrar os conceitos fundamentais de compilação. O projeto implementa **apenas as duas primeiras fases** de um compilador: **análise léxica** e **análise sintática**, utilizando **Flex** e **Bison**.

## 🏗️ Arquitetura

### Estrutura do Projeto

```
src/
├── lexer/           # Análise Léxica (Flex)
│   ├── SimpleJavaLexer.java
│   ├── Token.java
│   └── JavaLexer.flex
├── parser/          # Análise Sintática (Bison)
│   ├── ASTNode.java
│   ├── TokenType.java
│   └── JavaParser.y
├── util/            # Utilitários
│   └── Logger.java
└── generated/       # Arquivos gerados por Flex/Bison
    ├── JavaLexer.java
    ├── JavaParser.java
    └── sym.java
```

## 🔧 Componentes Principais

### 1. Análise Léxica (`lexer/`) - **Flex**

**JavaLexer.flex**
- Definição Flex para análise léxica
- Reconhece 54+ tipos de tokens Java
- Suporta palavras reservadas, identificadores, literais
- Operadores aritméticos, relacionais e lógicos
- Trata comentários e espaços em branco

**SimpleJavaLexer.java** (Legacy)
- Implementação manual alternativa
- Mantida para compatibilidade

**Token.java**
- Representa um token com tipo, valor, linha e coluna
- Suporta diferentes tipos de valores (Object, String)

### 2. Análise Sintática (`parser/`) - **Bison/CUP**

**JavaParser.y**
- Gramática Bison/CUP para análise sintática
- Define regras completas para Java
- Suporte a classes, métodos, expressões
- Controle de fluxo (if, while, for)
- **Integrado ao sistema atual**

**ASTNode.java**
- Representa nós da Árvore Sintática Abstrata (AST)
- Suporta filhos múltiplos e informações de posição
- Métodos para navegação e impressão da árvore

**TokenType.java**
- Enum com todos os tipos de tokens suportados
- Categorias: palavras reservadas, literais, operadores, delimitadores

### 3. Arquivos Gerados (`generated/`)

**JavaLexer.java** (Gerado por Flex)
- Lexer Java gerado automaticamente
- Integração com CUP para parser

**JavaParser.java** (Gerado por CUP)
- Parser Java gerado automaticamente
- Implementa a gramática definida em JavaParser.y

**sym.java** (Gerado por CUP)
- Constantes de símbolos para tokens
- Interface entre lexer e parser

### 4. Sistema de Logging (`util/`)

**Logger.java**
- Sistema de logging com diferentes níveis
- Suporte a modo verbose para debug
- Timestamps e formatação colorida
- Separadores visuais para organização

## 🚀 Como Usar

### 📋 Pré-requisitos

**Sistemas Operacionais Suportados:**
- ✅ **Linux** (Ubuntu, Debian, CentOS, Fedora, etc.)
- ✅ **macOS** (10.14+)
- ✅ **Windows** (10/11 com WSL2 ou Git Bash)

**Dependências Necessárias:**
- **Java JDK 8+** (OpenJDK ou Oracle JDK)
- **Flex** (gerador de analisador léxico)
- **Bison** (gerador de analisador sintático)
- **GCC** (compilador C para Flex/Bison)
- **Bash** (shell para scripts)

### 🔧 Instalação das Dependências

#### **Linux (Ubuntu/Debian):**
```bash
sudo apt update
sudo apt install openjdk-11-jdk flex bison gcc build-essential
```

#### **Linux (CentOS/RHEL/Fedora):**
```bash
# CentOS/RHEL
sudo yum install java-11-openjdk-devel flex bison gcc

# Fedora
sudo dnf install java-11-openjdk-devel flex bison gcc
```

#### **macOS:**
```bash
# Instalar Homebrew (se não tiver)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Instalar dependências
brew install openjdk@11 flex bison gcc
```

#### **Windows (WSL2):**
```bash
# No WSL2 (Ubuntu)
sudo apt update
sudo apt install openjdk-11-jdk flex bison gcc build-essential
```

#### **Windows (Git Bash):**
```bash
# Instalar via Chocolatey
choco install openjdk11 flex bison mingw

# Ou baixar manualmente:
# - OpenJDK: https://adoptium.net/
# - Flex: https://github.com/westes/flex/releases
# - Bison: https://www.gnu.org/software/bison/
```

### 🏗️ Compilação

```bash
# Tornar o script executável (Linux/macOS)
chmod +x build.sh

# Compilação normal
./build.sh

# Compilação com logs detalhados
./build.sh --verbose

# Windows (Git Bash)
bash build.sh
```

### 🧪 Execução dos Testes

#### **Teste Básico:**
```bash
# Analisar arquivo específico
java -cp bin Main examples/HelloWorld.java

# Com logs detalhados
java -cp bin Main examples/HelloWorld.java --verbose
```

#### **Teste Completo:**
```bash
# Executar todos os testes
java -cp bin TestPrograms

# Com logs detalhados
java -cp bin TestPrograms --verbose
```

#### **Teste de Erros:**
```bash
# Testar detecção de erros sintáticos
java -cp bin Main examples/PascalTestWithError.java --verbose

# Testar diferentes tipos de erros
java -cp bin Main examples/ErrorExamples.java --verbose
```

### 🌐 Testando em Diferentes Sistemas

#### **Linux:**
```bash
# Verificar dependências
java -version
flex --version
bison --version
gcc --version

# Executar teste
./build.sh && java -cp bin Main examples/HelloWorld.java
```

#### **macOS:**
```bash
# Verificar dependências
java -version
flex --version
bison --version
gcc --version

# Executar teste
./build.sh && java -cp bin Main examples/HelloWorld.java
```

#### **Windows (WSL2):**
```bash
# No terminal WSL2
java -version
flex --version
bison --version
gcc --version

# Executar teste
./build.sh && java -cp bin Main examples/HelloWorld.java
```

#### **Windows (Git Bash):**
```bash
# Verificar dependências
java -version
flex --version
bison --version
gcc --version

# Executar teste
bash build.sh && java -cp bin Main examples/HelloWorld.java
```

### 📁 Estrutura de Testes

```
examples/
├── HelloWorld.java          # Teste básico
├── CompleteTest.java        # Teste complexo
├── PascalTest.java          # Conversão Pascal→Java
├── PascalTestWithError.java # Teste de erro
└── ErrorExamples.java       # Múltiplos erros
```

### 🔍 Verificação de Funcionamento

#### **Teste de Análise Léxica:**
```bash
# Deve mostrar tokens reconhecidos
java -cp bin Main examples/HelloWorld.java --verbose
```

#### **Teste de Análise Sintática:**
```bash
# Deve construir AST com sucesso
java -cp bin Main examples/HelloWorld.java
```

#### **Teste de Detecção de Erros:**
```bash
# Deve mostrar erro claro e explicativo
java -cp bin Main examples/PascalTestWithError.java --verbose
```

### 🚨 Solução de Problemas

#### **Erro: "java: command not found"**
```bash
# Linux/macOS
export PATH=$PATH:/usr/lib/jvm/java-11-openjdk/bin

# Windows
# Adicionar Java ao PATH nas variáveis de ambiente
```

#### **Erro: "flex: command not found"**
```bash
# Linux
sudo apt install flex

# macOS
brew install flex

# Windows
# Instalar via Chocolatey ou baixar manualmente
```

#### **Erro: "bison: command not found"**
```bash
# Linux
sudo apt install bison

# macOS
brew install bison

# Windows
# Instalar via Chocolatey ou baixar manualmente
```

#### **Erro: "gcc: command not found"**
```bash
# Linux
sudo apt install gcc build-essential

# macOS
xcode-select --install

# Windows
# Instalar MinGW ou usar WSL2
```

#### **Erro: "Permission denied"**
```bash
# Linux/macOS
chmod +x build.sh

# Windows
# Executar como administrador ou usar Git Bash
```

### 📊 Exemplo de Saída Esperada

```
🛠️  Construindo compilador Java com Flex e Bison...
🔍 Verificando dependências...
✅ Java JDK encontrado
✅ Flex encontrado
✅ Bison encontrado
✅ GCC encontrado
🔨 Gerando analisador léxico com Flex...
✅ Flex executado com sucesso
🔨 Gerando analisador sintático com Bison...
✅ Bison executado com sucesso
🔨 Compilando componentes Java...
✅ Compilação concluída com sucesso!

🚀 Executando análise léxica e sintática...
========================================
🔍 Testando com Flex (Análise Léxica)...
--- Tokens gerados pelo Flex ---
[Tokens do arquivo...]

🔍 Testando com analisador Java completo...
============================================================
  COMPILADOR JAVA - ANÁLISE LÉXICA E SINTÁTICA
============================================================
🔍 Arquivo: examples/HelloWorld.java
[Timestamp] ℹ️  INFO  Fase 1: Leitura do arquivo concluída
📋 [LEXER] Analisando tokens...
[Timestamp] ✅ SUCCESS ✓ 83 tokens encontrados
📋 [PARSER] Construindo AST...
[Timestamp] ✅ SUCCESS ✓ AST construída com sucesso

============================================================
  ANÁLISE CONCLUÍDA COM SUCESSO 🎉
============================================================
📊 Estatísticas:
   • Análise léxica: ✓ 83 tokens
   • Análise sintática: ✓ Concluída
   • AST gerada: ✓ 81 nós
```

## 📊 Recursos Suportados

### ✅ Implementado

**Análise Léxica:**
- ✅ 54 tipos de tokens suportados
- ✅ Palavras reservadas: `public`, `class`, `static`, `void`, `int`, `String`, `if`, `while`, etc.
- ✅ Literais: inteiros, strings, booleanos
- ✅ Operadores: `+`, `-`, `*`, `/`, `==`, `!=`, `<`, `>`, `&&`, `||`
- ✅ Delimitadores: `()`, `{}`, `[]`, `;`, `,`, `.`
- ✅ Comentários: `//` e `/* */`
- ✅ Reconhecimento de cadeias de acesso (`System.out.println`)

**Análise Sintática:**
- ✅ Parser funcional com AST
- ✅ Suporte a expressões complexas
- ✅ Chamadas de método aninhadas
- ✅ Controle de fluxo (`if`, `while`)
- ✅ Declaração de variáveis

**Análise Semântica:**
- ✅ Verificação de tipos completa
- ✅ Detecção de variáveis não declaradas
- ✅ Validação de operações aritméticas
- ✅ Sistema de escopos aninhados
- ✅ Verificação de compatibilidade de tipos

**Geração de Código:**
- ✅ Bytecode JVM válido e executável
- ✅ Instruções de stack completas
- ✅ Controle de fluxo com labels
- ✅ Estrutura de classe completa
- ✅ Suporte a chamadas de método

### 🔄 Recursos Avançados (Futuros)

**Melhorias Planejadas:**
- Herança (`extends`, `implements`)
- Interfaces
- Generics (`<T>`)
- Arrays multidimensionais
- Exceções (`try-catch-finally`)
- Modificadores (`private`, `protected`, `final`)
- Métodos customizados
- Múltiplas classes
- Parser Bison/Yacc integrado
- Otimizações de código
- Análise de fluxo de dados

## 🔍 Sistema de Logging

### Níveis de Log

- **DEBUG**: Informações detalhadas de debug
- **INFO**: Informações gerais do processo
- **WARN**: Avisos sobre problemas não críticos
- **ERROR**: Erros encontrados durante a compilação
- **SUCCESS**: Operações concluídas com sucesso

### Modo Verbose

Ative com `--verbose` para ver:
- Caracteres sendo analisados pelo lexer
- Tokens encontrados com posições
- Processo de verificação semântica
- Geração de instruções bytecode
- Estatísticas de compilação

## 📝 Exemplo de Uso

### Código Java Suportado

```java
public class HelloWorld {
    public static void main(String[] args) {
        int x = 10;
        String message = "Hello, World!";
        
        if (x > 5) {
            System.out.println(message);
        }
        
        int counter = 0;
        while (counter < 3) {
            System.out.println("Iteration");
            counter = counter + 1;
        }
    }
}
```

### Saída do Compilador

```
============================================================
  TESTES DO COMPILADOR JAVA
============================================================

📋 [LEXER] Testando análise léxica
✅ SUCCESS Análise léxica concluída: 25 tokens encontrados
✅ SUCCESS Lexer funcionando corretamente

📋 [SEMANTIC] Testando análise semântica
✅ SUCCESS Análise semântica concluída sem erros
✅ SUCCESS Type checker: nenhum erro encontrado

📋 [CODEGEN] Testando geração de código
✅ SUCCESS Geração de código concluída: 45 linhas geradas
✅ SUCCESS Arquivo .j gerado: TestProgram.j

============================================================
  TESTES CONCLUÍDOS
============================================================
```

## 🛠️ Desenvolvimento

### Adicionando Novos Tokens

1. Adicione o token em `TokenType.java`
2. Implemente o reconhecimento em `SimpleJavaLexer.java`
3. Atualize a gramática em `JavaParser.y` (se aplicável)

### Adicionando Novas Verificações Semânticas

1. Implemente a verificação em `TypeChecker.java`
2. Adicione mensagens de erro apropriadas
3. Teste com casos de uso específicos

### Adicionando Novas Instruções Bytecode

1. Implemente a geração em `BytecodeGenerator.java`
2. Adicione mapeamentos em `JVMInstructions.java`
3. Teste a execução do bytecode gerado

## 📚 Referências

- [Java Language Specification](https://docs.oracle.com/javase/specs/)
- [JVM Specification](https://docs.oracle.com/javase/specs/jvms/se11/html/)
- [Compiler Construction Principles](https://en.wikipedia.org/wiki/Compiler)
- [Flex/Bison Documentation](https://www.gnu.org/software/bison/)

## 🤝 Contribuição

Este é um projeto educacional. Para contribuir:

1. Fork o repositório
2. Crie uma branch para sua feature
3. Implemente melhorias ou correções
4. Adicione testes apropriados
5. Submeta um pull request

## 📄 Licença

Este projeto é para fins educacionais. Use livremente para aprendizado e ensino.
