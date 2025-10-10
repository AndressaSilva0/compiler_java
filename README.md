# 🖥️ Compilador Java Educacional

![Status](https://img.shields.io/badge/status-completo-green)  
![Linguagem](https://img.shields.io/badge/language-Java-orange)  
![Última atualização](https://img.shields.io/badge/última%20atualização-2025--01--27-brightgreen)

---

## Sumário
1. [Descrição do Projeto](#descrição-do-projeto)  
2. [Funcionalidades](#funcionalidades)  
3. [Pré-requisitos](#pré-requisitos)  
4. [Instalação](#instalação)  
5. [Como Usar em Diferentes Sistemas](#como-usar-em-diferentes-sistemas)  
6. [Sistema de Logging](#sistema-de-logging)  
7. [Exemplos de Uso](#exemplos-de-uso)  
8. [Estrutura do Projeto](#estrutura-do-projeto)
9. [Status do Projeto](#status-do-projeto)  
10. [Contribuição](#contribuição)  

---

## 🧠 Descrição do Projeto
O **Compilador Java Educacional** é um projeto **completo e funcional** que demonstra todas as fases de um compilador:  
- Análise Léxica  
- Análise Sintática  
- Análise Semântica  
- Geração de Código  

Ele processa código Java básico e gera **bytecode JVM válido**, pronto para execução.  
Ideal para **aprendizado de compiladores e funcionamento interno da JVM**.

> ✅ **PROJETO COMPLETO E PRONTO PARA USO** – Todas as fases principais implementadas e integradas.

---

## ⚙️ Funcionalidades
- ✅ **Análise Léxica** — Reconhecimento completo de tokens Java  
- ✅ **Análise Sintática** — Parser recursivo que constrói a AST  
- ✅ **Análise Semântica** — Verificação de tipos e escopos  
- ✅ **Geração de Código** — Bytecode JVM executável  
- ✅ **Sistema de Logging** — Logs detalhados para aprendizado  
- ✅ **Modo Verbose** — Mostra cada etapa da compilação  

### Recursos Suportados
- Palavras reservadas: `public`, `class`, `static`, `void`, `main`, `int`, `String`, `if`, `else`, `while`, `for`, `return`
- Literais: inteiros, strings, booleanos  
- Operadores: `+`, `-`, `*`, `/`, `==`, `!=`, `<`, `>`, `=`  
- Estruturas de controle: `if-else`, `while`, blocos `{}`  
- Declaração e inicialização de variáveis  
- Chamadas de método: `System.out.println()`  
- Sistema completo de **escopos e tipos**

---

## 🧩 Pré-requisitos

| Requisito | Versão Recomendada | Observação |
|------------|-------------------|-------------|
| **Java JDK** | 17+ | Pode usar OpenJDK ou Oracle JDK |
| **Terminal / Prompt** | Bash, PowerShell, zsh, etc. | Necessário para executar scripts |
| **Sistema Operacional** | Linux, macOS, Windows (ou WSL2) | Totalmente compatível com todos |

---

## ⚡ Instalação

### Linux / macOS
```bash
# Atualizar pacotes e instalar o Java
sudo apt update && sudo apt install openjdk-17-jdk -y

# Clonar o repositório
git clone https://github.com/seuusuario/compiler_java.git
cd compiler_java

# Compilar o projeto
./build.sh

# Com logs detalhados
./build.sh --verbose
```

### Windows (via PowerShell)
```powershell
# Verificar se o Java está instalado
java -version

# Clonar o repositório
git clone https://github.com/seuusuario/compiler_java.git
cd compiler_java

# Compilar usando o script batch
.\build.bat

# Ou modo detalhado
.\build.bat --verbose
```

💡 **Dica:**  
Se estiver usando o **Windows com WSL2**, siga os mesmos comandos de Linux.

---

## 🧭 Como Usar em Diferentes Sistemas

### 🐧 Linux / macOS
```bash
# Compilar e executar um exemplo
java -cp bin Main examples/HelloWorld.java

# Com logs detalhados
java -cp bin Main examples/HelloWorld.java --verbose

# Executar testes
java -cp bin TestPrograms
```

### 🪟 Windows
```powershell
# Compilar um exemplo
java -cp bin Main examples\HelloWorld.java

# Modo verbose
java -cp bin Main examples\HelloWorld.java --verbose

# Executar testes
java -cp bin TestPrograms
```

📘 **Observação:**  
No Windows, substitua as barras `/` por `\` nos caminhos.

---

## 🧹 Comandos Avançados

```bash
# Compilar manualmente todos os arquivos Java
javac -d bin src/util/*.java src/parser/*.java src/lexer/*.java src/semantic/*.java src/codegen/*.java test/*.java src/Main.java

# Limpar arquivos compilados
rm -rf bin/*
```

---

# 🧩 Sistema de Logging

## Níveis de Log

- 🔍 **DEBUG:** Informações detalhadas de debug  
- ℹ️ **INFO:** Informações gerais do processo  
- ⚠️ **WARN:** Avisos sobre problemas não críticos  
- ❌ **ERROR:** Erros encontrados durante a compilação  
- ✅ **SUCCESS:** Operações concluídas com sucesso  

---

## 🗣️ Modo Verbose

Ative com `--verbose` para acompanhar todas as etapas:

- Caracteres sendo analisados pelo lexer  
- Tokens encontrados com posições exatas  
- Construção da Árvore Sintática Abstrata (AST)  
- Processo de verificação semântica  
- Geração de instruções bytecode  
- Estatísticas detalhadas de compilação  

---

## 💡 Exemplos de Uso

### Código Java Suportado

```java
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
            System.out.println("Iteração: " + counter);
            counter = counter + 1;
        }
    }
}
```

---

### Bytecode Gerado (Exemplo)

```java
.class public HelloWorld
.super java/lang/Object

.method public <init>()V
  aload_0
  invokespecial java/lang/Object/<init>()V
  return
.end method

.method public static main([Ljava/lang/String;)V
  .limit stack 100
  .limit locals 100

  ldc "Hello, World!"
  getstatic java/lang/System/out Ljava/io/PrintStream;
  swap
  invokevirtual java/io/PrintStream/println(Ljava/lang/Object;)V
  
  ; ... resto do código gerado
  return
.end method
```

---

### Saída do Compilador

```text
============================================================
  COMPILADOR JAVA - INICIANDO COMPILAÇÃO
============================================================
🔍 Arquivo: examples/HelloWorld.java

📋 [LEXER] Analisando tokens...
✅ SUCCESS 47 tokens encontrados

📋 [PARSER] Construindo AST...
✅ SUCCESS AST construída com sucesso

📋 [SEMANTIC] Verificando tipos...
✅ SUCCESS Verificação semântica concluída

📋 [CODEGEN] Gerando bytecode...
✅ SUCCESS Bytecode gerado: HelloWorld.j

============================================================
  COMPILAÇÃO CONCLUÍDA COM SUCESSO 🎉
============================================================
📊 Estatísticas:
   • Tokens: 47
   • Linhas de bytecode: 28
   • Arquivo gerado: HelloWorld.j
```

---

## 📁 Estrutura do Projeto

```text
compiler_java/
├── src/
│   ├── lexer/           # ✅ Análise Léxica
│   │   ├── SimpleJavaLexer.java  # Lexer manual completo
│   │   └── Token.java            # Representação de tokens
│   ├── parser/          # ✅ Análise Sintática  
│   │   ├── Parser.java           # Parser recursivo funcional
│   │   ├── ASTNode.java          # Árvore Sintática Abstrata
│   │   └── TokenType.java        # Tipos de tokens
│   ├── semantic/        # ✅ Análise Semântica
│   │   ├── TypeChecker.java      # Verificação de tipos
│   │   └── SymbolTable.java      # Tabela de símbolos
│   ├── codegen/         # ✅ Geração de Código
│   │   ├── BytecodeGenerator.java # Gerador de bytecode
│   │   └── JVMInstructions.java   # Utilitários JVM
│   └── util/            # ✅ Utilitários
│       ├── Logger.java           # Sistema de logging
│       └── BytecodeRunner.java   # Executor de bytecode
├── test/               # ✅ Testes
│   └── TestPrograms.java         # Testes completos
├── examples/           # ✅ Exemplos
│   └── HelloWorld.java           # Exemplo de uso
├── bin/                # ✅ Arquivos compilados
└── README.md           # ✅ Documentação
```

---

## 🚀 Status do Projeto

✅ **COMPLETO E FUNCIONAL**  
Todas as fases principais implementadas e integradas:

- ✅ **Análise Léxica** — Reconhecimento completo de tokens  
- ✅ **Análise Sintática** — Parser construindo AST corretamente  
- ✅ **Análise Semântica** — Verificação de tipos e escopos  
- ✅ **Geração de Código** — Bytecode JVM válido e executável  
- ✅ **Sistema de Logging** — Logs detalhados para aprendizado  
- ✅ **Testes** — Suíte de testes abrangente  

---

## 🤝 Contribuição

Sinta-se à vontade para contribuir!  
Você pode abrir uma **issue** ou enviar um **pull request** com melhorias, correções ou novas funcionalidades.

---
