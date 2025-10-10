# Compilador Java Educacional

## 📋 Visão Geral

Este é um compilador Java educacional desenvolvido para demonstrar os conceitos fundamentais de compilação. O projeto implementa as principais fases de um compilador: análise léxica, análise sintática, análise semântica e geração de código.

## 🏗️ Arquitetura

### Estrutura do Projeto

```
src/
├── lexer/           # Análise Léxica
│   ├── SimpleJavaLexer.java
│   ├── Token.java
│   └── JavaLexer.flex
├── parser/          # Análise Sintática
│   ├── ASTNode.java
│   ├── TokenType.java
│   └── JavaParser.y
├── semantic/        # Análise Semântica
│   ├── TypeChecker.java
│   └── SymbolTable.java
├── codegen/         # Geração de Código
│   ├── BytecodeGenerator.java
│   └── JVMInstructions.java
└── util/            # Utilitários
    └── Logger.java
```

## 🔧 Componentes Principais

### 1. Análise Léxica (`lexer/`)

**SimpleJavaLexer.java**
- Implementa um lexer manual para Java
- Reconhece tokens básicos: palavras reservadas, identificadores, literais
- Suporta operadores aritméticos, relacionais e lógicos
- Trata comentários e espaços em branco

**Token.java**
- Representa um token com tipo, valor, linha e coluna
- Suporta diferentes tipos de valores (Object, String)

**JavaLexer.flex**
- Definição Flex para lexer alternativo (não utilizado atualmente)

### 2. Análise Sintática (`parser/`)

**ASTNode.java**
- Representa nós da Árvore Sintática Abstrata (AST)
- Suporta filhos múltiplos e informações de posição
- Métodos para navegação e impressão da árvore

**TokenType.java**
- Enum com todos os tipos de tokens suportados
- Categorias: palavras reservadas, literais, operadores, delimitadores

**JavaParser.y**
- Gramática Bison/Yacc para análise sintática
- Define regras para classes, métodos, expressões
- **Nota**: Não está integrado ao sistema atual

### 3. Análise Semântica (`semantic/`)

**TypeChecker.java**
- Verifica compatibilidade de tipos
- Detecta variáveis não declaradas
- Valida operações aritméticas e lógicas
- Sistema de escopos aninhados

**SymbolTable.java**
- Tabela de símbolos com suporte a escopos
- Armazena informações de variáveis, métodos e classes
- Suporte a herança de escopos

### 4. Geração de Código (`codegen/`)

**BytecodeGenerator.java**
- Gera bytecode JVM válido
- Suporta instruções básicas: load, store, operações
- Gera estrutura de classe completa
- Suporte a controle de fluxo (if, while)

**JVMInstructions.java**
- Mapeamento de tipos Java para descritores JVM
- Instruções de carga e armazenamento
- Utilitários para descritores de método

### 5. Sistema de Logging (`util/`)

**Logger.java**
- Sistema de logging com diferentes níveis
- Suporte a modo verbose para debug
- Timestamps e formatação colorida
- Separadores visuais para organização

## 🚀 Como Usar

### Compilação

```bash
# Compilação normal
./build.sh

# Compilação com logs detalhados
./build.sh --verbose
```

### Execução dos Testes

```bash
# Executar testes básicos
java -cp bin TestPrograms

# Executar com logs detalhados
java -cp bin TestPrograms --verbose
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
