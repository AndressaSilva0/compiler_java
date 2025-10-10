package parser;

import lexer.Token;
import java.util.*;

public class SimpleParser {
    private final List<Token> tokens;
    private int position;
    
    public SimpleParser(List<Token> tokens) {
        this.tokens = tokens;
        this.position = 0;
    }
    
    public ASTNode parse() {
        return parseClassDeclaration();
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
            if (match(TokenType.INT, TokenType.STRING)) {
                statements.add(parseVariableDeclaration());
            } else if (match(TokenType.IDENTIFIER)) {
                statements.add(parseSimpleStatement());
            } else {
                // Pular tokens desconhecidos para continuar
                position++;
            }
        }
        
        consume(TokenType.RBRACE);
        return new ASTNode("Block", statements);
    }
    
    private ASTNode parseVariableDeclaration() {
        ASTNode typeNode = parseType();
        Token varName = consume(TokenType.IDENTIFIER);
        
        if (match(TokenType.ASSIGN)) {
            consume(TokenType.ASSIGN);
            ASTNode initializer = parseSimpleExpression();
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
    
    private ASTNode parseSimpleStatement() {
        // Para declarações simples como printMessage(message);
        Token identifier = consume(TokenType.IDENTIFIER);
        
        if (match(TokenType.LPAREN)) {
            // Chamada de método simples
            consume(TokenType.LPAREN);
            List<ASTNode> args = new ArrayList<>();
            
            if (!match(TokenType.RPAREN)) {
                args.add(parseSimpleExpression());
                while (match(TokenType.COMMA)) {
                    consume(TokenType.COMMA);
                    args.add(parseSimpleExpression());
                }
            }
            
            consume(TokenType.RPAREN);
            consume(TokenType.SEMICOLON);
            
            return new ASTNode("MethodCall", identifier.value, args);
        } else {
            // Atribuição ou outra coisa
            consume(TokenType.SEMICOLON);
            return new ASTNode("ExpressionStmt", new ASTNode("Identifier", identifier.value));
        }
    }
    
    private ASTNode parseSimpleExpression() {
        if (match(TokenType.IDENTIFIER)) {
            Token token = consume(TokenType.IDENTIFIER);
            return new ASTNode("Identifier", token.value);
        } else if (match(TokenType.STRING_LITERAL)) {
            Token token = consume(TokenType.STRING_LITERAL);
            return new ASTNode("StringLiteral", token.value);
        } else if (match(TokenType.INTEGER_LITERAL)) {
            Token token = consume(TokenType.INTEGER_LITERAL);
            return new ASTNode("IntLiteral", token.value);
        } else {
            throw new RuntimeException("Expressão simples esperada");
        }
    }
}
