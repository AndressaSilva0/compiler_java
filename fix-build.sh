#!/bin/bash

echo "🔧 Corrigindo problemas de compilação..."

# 1. Corrigir BytecodeRunner
cat > src/util/BytecodeRunner.java << 'EOF'
package util;

import java.io.*;

public class BytecodeRunner {
    
    public static void compileAndRunJasmin(String jasminFile) {
        try {
            String className = jasminFile.replace(".j", "");
            
            Logger.info("Compilando bytecode com Jasmin...");
            ProcessBuilder pb = new ProcessBuilder("java", "-jar", "jasmin.jar", jasminFile);
            Process process = pb.start();
            int result = process.waitFor();
            
            if (result == 0) {
                Logger.success("Bytecode compilado com sucesso");
                
                Logger.info("Executando classe...");
                ProcessBuilder runPb = new ProcessBuilder("java", className);
                runPb.redirectErrorStream(true);
                Process runProcess = runPb.start();
                
                // Capturar saída
                BufferedReader reader = new BufferedReader(new InputStreamReader(runProcess.getInputStream()));
                String line;
                while ((line = reader.readLine()) != null) {
                    System.out.println(line);
                }
                
                runProcess.waitFor();
                Logger.success("Execução concluída");
                
            } else {
                Logger.error("Erro ao compilar bytecode");
            }
            
        } catch (Exception e) {
            Logger.error("Erro ao executar bytecode: " + e.getMessage());
        }
    }
    
    public static void showBytecodeHelp() {
        System.out.println("\n📋 COMO EXECUTAR O BYTECODE GERADO:");
        System.out.println("1. Instale o Jasmin: http://jasmin.sourceforge.net/");
        System.out.println("2. Baixe jasmin.jar e coloque na pasta do projeto");
        System.out.println("3. Execute: java -jar jasmin.jar SeuArquivo.j");
        System.out.println("4. Execute: java SuaClasse");
        System.out.println("\n💡 Alternativa: Use o comando integrado:");
        System.out.println("   java Main seu_arquivo.java --verbose");
    }
}
EOF

# 2. Mover Parser para local correto (se existir)
if [ -f "src/lexer/Parser.java" ]; then
    mv src/lexer/Parser.java src/parser/
fi

# 3. Criar Parser simplificado
cat > src/parser/Parser.java << 'EOF'
package parser;

import lexer.Token;
import java.util.*;

public class Parser {
    private final List<Token> tokens;
    private int position;
    private ASTNode root;
    
    public Parser(List<Token> tokens) {
        this.tokens = tokens;
        this.position = 0;
        this.root = parseProgram();
    }
    
    public ASTNode getAST() {
        return root;
    }
    
    private Token currentToken() {
        if (position < tokens.size()) {
            return tokens.get(position);
        }
        return new Token(TokenType.EOF, "EOF", -1, -1);
    }
    
    private Token consume(TokenType expected) {
        Token current = currentToken();
        if (current.type == expected) {
            position++;
            return current;
        }
        throw new RuntimeException("Esperado " + expected + ", encontrado " + current.type);
    }
    
    private boolean match(TokenType... types) {
        for (TokenType type : types) {
            if (currentToken().type == type) {
                return true;
            }
        }
        return false;
    }
    
    private ASTNode parseProgram() {
        return parseClassDeclaration();
    }
    
    private ASTNode parseClassDeclaration() {
        consume(TokenType.PUBLIC);
        consume(TokenType.CLASS);
        Token className = consume(TokenType.IDENTIFIER);
        consume(TokenType.LBRACE);
        ASTNode mainMethod = parseMainMethod();
        consume(TokenType.RBRACE);
        return new ASTNode("ClassDeclaration", className.value, mainMethod);
    }
    
    private ASTNode parseMainMethod() {
        consume(TokenType.PUBLIC);
        consume(TokenType.STATIC);
        consume(TokenType.VOID);
        Token mainToken = consume(TokenType.MAIN);
        consume(TokenType.LPAREN);
        consume(TokenType.STRING);
        Token argsToken = consume(TokenType.IDENTIFIER);
        consume(TokenType.RPAREN);
        ASTNode block = parseBlock();
        return new ASTNode("MainMethod", mainToken.value, argsToken.value, block);
    }
    
    private ASTNode parseBlock() {
        consume(TokenType.LBRACE);
        List<ASTNode> statements = new ArrayList<>();
        while (!match(TokenType.RBRACE, TokenType.EOF)) {
            statements.add(parseStatement());
        }
        consume(TokenType.RBRACE);
        return new ASTNode("Block", statements);
    }
    
    private ASTNode parseStatement() {
        if (match(TokenType.INT, TokenType.STRING)) {
            return parseVariableDeclaration();
        } else if (match(TokenType.IF)) {
            return parseIfStatement();
        } else if (match(TokenType.WHILE)) {
            return parseWhileStatement();
        } else if (match(TokenType.LBRACE)) {
            return parseBlock();
        } else {
            return parseExpressionStatement();
        }
    }
    
    private ASTNode parseVariableDeclaration() {
        ASTNode typeNode = parseType();
        Token varName = consume(TokenType.IDENTIFIER);
        
        if (match(TokenType.ASSIGN)) {
            consume(TokenType.ASSIGN);
            ASTNode initializer = parseExpression();
            consume(TokenType.SEMICOLON);
            return new ASTNode("VarDecl", typeNode, varName.value, initializer);
        } else {
            consume(TokenType.SEMICOLON);
            return new ASTNode("VarDecl", typeNode, varName.value);
        }
    }
    
    private ASTNode parseType() {
        if (match(TokenType.INT)) {
            Token token = consume(TokenType.INT);
            return new ASTNode("Type", token.value);
        } else if (match(TokenType.STRING)) {
            Token token = consume(TokenType.STRING);
            return new ASTNode("Type", token.value);
        } else {
            throw new RuntimeException("Tipo esperado");
        }
    }
    
    private ASTNode parseIfStatement() {
        consume(TokenType.IF);
        consume(TokenType.LPAREN);
        ASTNode condition = parseExpression();
        consume(TokenType.RPAREN);
        ASTNode thenBranch = parseStatement();
        
        if (match(TokenType.ELSE)) {
            consume(TokenType.ELSE);
            ASTNode elseBranch = parseStatement();
            return new ASTNode("IfStmt", condition, thenBranch, elseBranch);
        }
        return new ASTNode("IfStmt", condition, thenBranch);
    }
    
    private ASTNode parseWhileStatement() {
        consume(TokenType.WHILE);
        consume(TokenType.LPAREN);
        ASTNode condition = parseExpression();
        consume(TokenType.RPAREN);
        ASTNode body = parseStatement();
        return new ASTNode("WhileStmt", condition, body);
    }
    
    private ASTNode parseExpressionStatement() {
        ASTNode expr = parseExpression();
        consume(TokenType.SEMICOLON);
        return new ASTNode("ExpressionStmt", expr);
    }
    
    private ASTNode parseExpression() {
        return parseAssignment();
    }
    
    private ASTNode parseAssignment() {
        if (match(TokenType.IDENTIFIER) && lookahead(1) == TokenType.ASSIGN) {
            Token identifier = consume(TokenType.IDENTIFIER);
            consume(TokenType.ASSIGN);
            ASTNode value = parseExpression();
            return new ASTNode("Assignment", identifier.value, value);
        }
        return parseEquality();
    }
    
    private ASTNode parseEquality() {
        ASTNode left = parseComparison();
        while (match(TokenType.EQUALS, TokenType.NOT_EQUALS)) {
            Token operator = consume(currentToken().type);
            ASTNode right = parseComparison();
            left = new ASTNode("BinaryOp", operator.value, left, right);
        }
        return left;
    }
    
    private ASTNode parseComparison() {
        ASTNode left = parseAddition();
        while (match(TokenType.LESS_THAN, TokenType.GREATER_THAN)) {
            Token operator = consume(currentToken().type);
            ASTNode right = parseAddition();
            left = new ASTNode("BinaryOp", operator.value, left, right);
        }
        return left;
    }
    
    private ASTNode parseAddition() {
        ASTNode left = parseMultiplication();
        while (match(TokenType.PLUS, TokenType.MINUS)) {
            Token operator = consume(currentToken().type);
            ASTNode right = parseMultiplication();
            left = new ASTNode("BinaryOp", operator.value, left, right);
        }
        return left;
    }
    
    private ASTNode parseMultiplication() {
        ASTNode left = parsePrimary();
        while (match(TokenType.MULTIPLY, TokenType.DIVIDE)) {
            Token operator = consume(currentToken().type);
            ASTNode right = parsePrimary();
            left = new ASTNode("BinaryOp", operator.value, left, right);
        }
        return left;
    }
    
    private ASTNode parsePrimary() {
        if (match(TokenType.INTEGER_LITERAL)) {
            Token token = consume(TokenType.INTEGER_LITERAL);
            return new ASTNode("IntLiteral", token.value);
        } else if (match(TokenType.STRING_LITERAL)) {
            Token token = consume(TokenType.STRING_LITERAL);
            return new ASTNode("StringLiteral", token.value);
        } else if (match(TokenType.IDENTIFIER)) {
            Token token = consume(TokenType.IDENTIFIER);
            return new ASTNode("Identifier", token.value);
        } else if (match(TokenType.LPAREN)) {
            consume(TokenType.LPAREN);
            ASTNode expr = parseExpression();
            consume(TokenType.RPAREN);
            return expr;
        } else {
            throw new RuntimeException("Expressão primária esperada");
        }
    }
    
    private TokenType lookahead(int offset) {
        if (position + offset < tokens.size()) {
            return tokens.get(position + offset).type;
        }
        return TokenType.EOF;
    }
}
EOF

echo "✅ Correções aplicadas!"
echo "🚀 Agora execute: ./build.sh --verbose"