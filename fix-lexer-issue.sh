#!/bin/bash

echo "🔧 Corrigindo problema específico do lexer..."

# 1. Primeiro verificar o que está no arquivo de exemplo
echo "📝 Conteúdo do arquivo de exemplo:"
cat examples/HelloWorld.java

echo ""
echo "🔍 O problema: O lexer não está reconhecendo '[' e ']' em String[] args"

# 2. Atualizar o TokenType para suportar colchetes
cat > src/parser/TokenType.java << 'EOF'
package parser;

public enum TokenType {
    // Palavras reservadas
    PUBLIC, CLASS, STATIC, VOID, MAIN,
    INT, STRING, BOOLEAN,
    IF, ELSE, WHILE, FOR, RETURN,
    NEW, THIS,
    
    // Literais
    INTEGER_LITERAL, STRING_LITERAL, BOOLEAN_LITERAL,
    
    // Identificadores
    IDENTIFIER,
    
    // Operadores
    PLUS, MINUS, MULTIPLY, DIVIDE,
    ASSIGN, EQUALS, NOT_EQUALS,
    LESS_THAN, GREATER_THAN,
    
    // Delimitadores
    LPAREN, RPAREN, LBRACE, RBRACE,
    LBRACKET, RBRACKET, SEMICOLON, COMMA, DOT,
    
    // Outros
    UNKNOWN, EOF
}
EOF

# 3. Atualizar o SimpleJavaLexer para reconhecer colchetes
cat > src/lexer/SimpleJavaLexer.java << 'EOF'
package lexer;

import java.util.*;
import parser.TokenType;
import util.Logger;

public class SimpleJavaLexer {
    private final String input;
    private int position;
    private int line;
    private int column;
    private final List<Token> tokens;
    
    public SimpleJavaLexer(String input) {
        this.input = input;
        this.position = 0;
        this.line = 1;
        this.column = 1;
        this.tokens = new ArrayList<>();
    }
    
    public List<Token> tokenize() {
        Logger.debug("Iniciando análise léxica...");
        Logger.debug("Entrada: " + input.substring(0, Math.min(50, input.length())) + (input.length() > 50 ? "..." : ""));
        
        while (position < input.length()) {
            char current = input.charAt(position);
            
            if (Character.isWhitespace(current)) {
                handleWhitespace(current);
            } else if (Character.isLetter(current) || current == '_') {
                handleIdentifier();
            } else if (Character.isDigit(current)) {
                handleNumber();
            } else if (current == '"') {
                handleString();
            } else if (current == '/') {
                handleComment();
            } else {
                handleOperatorOrDelimiter();
            }
        }
        
        tokens.add(new Token(TokenType.EOF, "EOF", line, column));
        Logger.success("Análise léxica concluída: " + tokens.size() + " tokens encontrados");
        return tokens;
    }
    
    private void handleWhitespace(char current) {
        if (current == '\n') {
            line++;
            column = 1;
        } else if (current == '\t') {
            column += 4;
        } else {
            column++;
        }
        position++;
    }
    
    private void handleIdentifier() {
        int start = position;
        while (position < input.length() && 
               (Character.isLetterOrDigit(input.charAt(position)) || 
                input.charAt(position) == '_')) {
            position++;
            column++;
        }
        
        String lexeme = input.substring(start, position);
        TokenType type = getKeywordType(lexeme);
        tokens.add(new Token(type, lexeme, line, column - lexeme.length()));
    }
    
    private void handleNumber() {
        int start = position;
        while (position < input.length() && Character.isDigit(input.charAt(position))) {
            position++;
            column++;
        }
        
        String lexeme = input.substring(start, position);
        try {
            int value = Integer.parseInt(lexeme);
            tokens.add(new Token(TokenType.INTEGER_LITERAL, value, line, column - lexeme.length()));
        } catch (NumberFormatException e) {
            tokens.add(new Token(TokenType.UNKNOWN, lexeme, line, column - lexeme.length()));
        }
    }
    
    private void handleString() {
        int start = position;
        position++; // pular aspas inicial
        column++;
        
        StringBuilder sb = new StringBuilder();
        while (position < input.length() && input.charAt(position) != '"') {
            if (input.charAt(position) == '\\') {
                position++; column++;
                if (position < input.length()) {
                    sb.append(input.charAt(position));
                }
            } else {
                sb.append(input.charAt(position));
            }
            position++;
            column++;
        }
        
        if (position < input.length() && input.charAt(position) == '"') {
            position++;
            column++;
        }
        
        tokens.add(new Token(TokenType.STRING_LITERAL, sb.toString(), line, column - sb.length() - 2));
    }
    
    private void handleComment() {
        if (position + 1 < input.length() && input.charAt(position + 1) == '/') {
            // Comentário de linha
            while (position < input.length() && input.charAt(position) != '\n') {
                position++;
                column++;
            }
        } else {
            handleOperatorOrDelimiter();
        }
    }
    
    private void handleOperatorOrDelimiter() {
        char current = input.charAt(position);
        
        switch (current) {
            case '+': tokens.add(new Token(TokenType.PLUS, "+", line, column)); break;
            case '-': tokens.add(new Token(TokenType.MINUS, "-", line, column)); break;
            case '*': tokens.add(new Token(TokenType.MULTIPLY, "*", line, column)); break;
            case '/': tokens.add(new Token(TokenType.DIVIDE, "/", line, column)); break;
            case '=': 
                if (position + 1 < input.length() && input.charAt(position + 1) == '=') {
                    tokens.add(new Token(TokenType.EQUALS, "==", line, column));
                    position++; column++;
                } else {
                    tokens.add(new Token(TokenType.ASSIGN, "=", line, column));
                }
                break;
            case '!': 
                if (position + 1 < input.length() && input.charAt(position + 1) == '=') {
                    tokens.add(new Token(TokenType.NOT_EQUALS, "!=", line, column));
                    position++; column++;
                }
                break;
            case '<': tokens.add(new Token(TokenType.LESS_THAN, "<", line, column)); break;
            case '>': tokens.add(new Token(TokenType.GREATER_THAN, ">", line, column)); break;
            case '(': tokens.add(new Token(TokenType.LPAREN, "(", line, column)); break;
            case ')': tokens.add(new Token(TokenType.RPAREN, ")", line, column)); break;
            case '{': tokens.add(new Token(TokenType.LBRACE, "{", line, column)); break;
            case '}': tokens.add(new Token(TokenType.RBRACE, "}", line, column)); break;
            case '[': tokens.add(new Token(TokenType.LBRACKET, "[", line, column)); break;
            case ']': tokens.add(new Token(TokenType.RBRACKET, "]", line, column)); break;
            case ';': tokens.add(new Token(TokenType.SEMICOLON, ";", line, column)); break;
            case ',': tokens.add(new Token(TokenType.COMMA, ",", line, column)); break;
            case '.': tokens.add(new Token(TokenType.DOT, ".", line, column)); break;
            default: 
                tokens.add(new Token(TokenType.UNKNOWN, String.valueOf(current), line, column));
        }
        
        position++;
        column++;
    }
    
    private TokenType getKeywordType(String lexeme) {
        switch (lexeme) {
            case "public": return TokenType.PUBLIC;
            case "class": return TokenType.CLASS;
            case "static": return TokenType.STATIC;
            case "void": return TokenType.VOID;
            case "main": return TokenType.MAIN;
            case "String": return TokenType.STRING;
            case "int": return TokenType.INT;
            case "if": return TokenType.IF;
            case "else": return TokenType.ELSE;
            case "while": return TokenType.WHILE;
            case "for": return TokenType.FOR;
            case "return": return TokenType.RETURN;
            case "new": return TokenType.NEW;
            case "this": return TokenType.THIS;
            case "true": case "false": return TokenType.BOOLEAN_LITERAL;
            case "System": return TokenType.IDENTIFIER;
            case "out": return TokenType.IDENTIFIER;
            case "println": return TokenType.IDENTIFIER;
            default: return TokenType.IDENTIFIER;
        }
    }
}
EOF

# 4. Atualizar o Parser para lidar com String[] args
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
        throw new RuntimeException("Esperado " + expected + ", encontrado " + current.type + 
                                 " na linha " + current.line + ", coluna " + current.column);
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
        
        // Suporte a String[] args
        if (match(TokenType.LBRACKET)) {
            consume(TokenType.LBRACKET);
            consume(TokenType.RBRACKET);
        }
        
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
            throw new RuntimeException("Expressão primária esperada. Encontrado: " + currentToken().type);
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

echo "✅ Problema do lexer corrigido!"
echo "🚀 Recompilando o projeto..."
./build.sh

echo ""
echo "🎯 Agora teste novamente:"
echo "java -cp bin Main examples/HelloWorld.java --verbose"
EOF

# Dar permissão e executar
chmod +x fix-lexer-issue.sh
./fix-lexer-issue.sh