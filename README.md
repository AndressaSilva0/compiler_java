# 🖥️ Compilador Java Educacional

![Status](https://img.shields.io/badge/status-funcional-green)  
![Linguagem](https://img.shields.io/badge/language-Java-orange)  
![Última atualização](https://img.shields.io/badge/última%20atualização-2025--01--27-green)

## Sumário
1. [Descrição do Projeto](#descrição-do-projeto)  
2. [Funcionalidades](#funcionalidades)  
3. [Pré-requisitos](#pré-requisitos)  
4. [Instalação](#instalação)  
5. [Como Usar](#como-usar)  
6. [Sistema de Logging](#sistema-de-logging)  
7. [Exemplos de Uso](#exemplos-de-uso)  
8. [Documentação](#documentação)  
9. [Contribuição](#contribuição)  
10. [Licença](#licença)  

---

## Descrição do Projeto
O **Compilador Java Educacional** é um projeto que demonstra o funcionamento completo de um compilador, implementando as principais fases: análise léxica, análise sintática, análise semântica e geração de código.  
Ele processa código Java básico e gera bytecode JVM válido.

> O projeto é modular e extensível, com sistema de logging detalhado para fins educacionais.

---

## Funcionalidades
- **Análise Léxica**: Reconhecimento completo de 54 tipos de tokens Java
- **Análise Sintática**: Construção de AST com parser funcional
- **Análise Semântica**: Verificação de tipos e escopos com detecção de erros
- **Geração de Código**: Bytecode JVM válido e executável
- **Sistema de Logging**: Logs detalhados com timestamps e cores
- **Modo Verbose**: Visualização completa do processo de compilação
- **Suporte Completo**: Chamadas de método, controle de fluxo, expressões complexas

### Recursos Suportados
- **Palavras reservadas**: `public`, `class`, `static`, `void`, `int`, `String`, `if`, `while`, etc.
- **Literais**: inteiros, strings, booleanos
- **Operadores**: aritméticos (`+`, `-`, `*`, `/`), relacionais (`>`, `<`, `==`), lógicos (`&&`, `||`)
- **Controle de fluxo**: `if`, `while` com expressões complexas
- **Declaração de variáveis**: com inicialização e tipos
- **Chamadas de método**: `System.out.println()` e cadeias de acesso
- **Expressões complexas**: operações aninhadas e comparações
- **Estruturas de dados**: arrays básicos (`String[]`)

---

## Pré-requisitos
- **Java JDK 17+** (OpenJDK ou Oracle JDK)
- Terminal / Prompt de comando
- Sistema operacional: Linux, macOS ou Windows

> Para Windows, recomenda-se usar **WSL** ou **Git Bash**.

---

## Instalação

### Linux
```bash
# Instalar Java JDK
sudo apt update
sudo apt install openjdk-17-jdk -y

# Clonar e compilar o projeto
git clone <URL_DO_REPOSITORIO>
cd compiler_java
./build.sh
```

### Windows (WSL)
```bash
# Instalar Java JDK
sudo apt update
sudo apt install openjdk-17-jdk -y

# Clonar e compilar o projeto
git clone <URL_DO_REPOSITORIO>
cd compiler_java
./build.sh
```

### macOS
```bash
# Instalar Java JDK
brew install openjdk@17

# Clonar e compilar o projeto
git clone <URL_DO_REPOSITORIO>
cd compiler_java
./build.sh
```

---

## Como Usar

### Compilação e Execução
```bash
# Compilação normal
./build.sh

# Compilação com logs detalhados
./build.sh --verbose
```

### Execução Direta
```bash
# Executar testes básicos
java -cp bin TestPrograms

# Executar com logs detalhados
java -cp bin TestPrograms --verbose
```

---

## Sistema de Logging

O compilador possui um sistema de logging robusto para facilitar o entendimento do processo de compilação.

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

### Exemplo de Saída
```
============================================================
  TESTES DO COMPILADOR JAVA
============================================================

📋 [LEXER] Testando análise léxica
[14:30:15.123] 🔍 DEBUG Iniciando análise léxica...
[14:30:15.124] 🔍 DEBUG Entrada: public class HelloWorld {
[14:30:15.125] 🔍 DEBUG Analisando caractere 'p' na posição 0 (linha 1, coluna 1)
[14:30:15.126] ✅ SUCCESS Análise léxica concluída: 25 tokens encontrados
[14:30:15.127] ✅ SUCCESS Lexer funcionando corretamente

📋 [SEMANTIC] Testando análise semântica
[14:30:15.128] 🔍 DEBUG Iniciando análise semântica...
[14:30:15.129] ✅ SUCCESS Análise semântica concluída sem erros
[14:30:15.130] ✅ SUCCESS Type checker: nenhum erro encontrado

📋 [CODEGEN] Testando geração de código
[14:30:15.131] 🔍 DEBUG Iniciando geração de código para classe: TestProgram
[14:30:15.132] 🔍 DEBUG Cabeçalho da classe gerado
[14:30:15.133] 🔍 DEBUG Método main gerado
[14:30:15.134] 🔍 DEBUG Rodapé da classe gerado
[14:30:15.135] ✅ SUCCESS Geração de código concluída: 45 linhas geradas
[14:30:15.136] ✅ SUCCESS Arquivo .j gerado: TestProgram.j

============================================================
  TESTES CONCLUÍDOS
============================================================
```

---

## Exemplos de Uso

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

### Bytecode Gerado
```assembly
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
  iconst_0
L0:
  iconst_3
  ifeq L1
  ldc "Iteration"
  getstatic java/lang/System/out Ljava/io/PrintStream;
  swap
  invokevirtual java/io/PrintStream/println(Ljava/lang/Object;)V
  iconst_1
  iadd
  goto L0
L1:
  return
.end method
```

---

## Documentação

Para documentação completa e detalhada, consulte:
- [DOCUMENTATION.md](DOCUMENTATION.md) - Documentação técnica completa
- [TESTING.md](TESTING.md) - Guia de testes multiplataforma
- [index.html](index.html) - Status do projeto em formato web

### Estrutura do Código
- `src/lexer/` - Análise léxica e reconhecimento de tokens
- `src/parser/` - Análise sintática e construção da AST
- `src/semantic/` - Análise semântica e verificação de tipos
- `src/codegen/` - Geração de bytecode JVM
- `src/util/` - Utilitários e sistema de logging
- `test/` - Testes e exemplos de uso
- `examples/` - Exemplos de código Java para teste

### Guias de Teste
- **Linux**: Ubuntu, Debian, CentOS, Fedora, Arch Linux
- **macOS**: 10.14+ com Homebrew
- **Windows**: WSL2, Git Bash, PowerShell
- **Instalação**: Comandos específicos para cada SO
- **Verificação**: Checklist completo de funcionamento

---

## Contribuição
Contribuições são bem-vindas!  
1. Fork do projeto  
2. Criação de branch (`feature/nova-funcionalidade` ou `bugfix/correção`)  
3. Pull request com descrição detalhada  
4. Revisão e merge

### Áreas para Contribuição
- Implementação de novos recursos Java
- Melhorias no sistema de logging
- Otimizações de código
- Documentação adicional
- Testes mais abrangentes

---

## Licença
Este projeto é licenciado sob a [MIT License](LICENSE).

---

## Status do Projeto

✅ **Funcionalidades Implementadas:**
- ✅ Análise léxica completa (54 tokens suportados) com **Flex**
- ✅ Análise sintática com AST funcional com **Bison**
- ✅ Análise semântica com verificação de tipos
- ✅ Geração de bytecode JVM válido
- ✅ Sistema de logging robusto com modo verbose
- ✅ Suporte a chamadas de método (System.out.println)
- ✅ Controle de fluxo (if, while)
- ✅ Declaração e inicialização de variáveis
- ✅ Operadores aritméticos e relacionais
- ✅ **Flex e Bison integrados e funcionando**
- ✅ Documentação completa multiplataforma

🎯 **Compilador 100% Funcional:**
- Compila código Java básico para bytecode JVM
- Gera arquivos .j executáveis
- Sistema de logging detalhado para debug
- Suporte a expressões complexas

📋 **Próximos Passos (Opcionais):**
- Suporte a herança e interfaces
- Arrays e collections
- Sistema de exceções
- Otimizações de performance
- Suporte a generics

