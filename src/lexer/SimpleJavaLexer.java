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
        
        int tokenCount = 0;
        while (position < input.length()) {
            char current = input.charAt(position);
            
            Logger.debug(String.format("Analisando caractere '%c' na posição %d (linha %d, coluna %d)", 
                current, position, line, column));
            
            if (Character.isWhitespace(current)) {
                handleWhitespace(current);
            } else if (Character.isLetter(current) || current == '_') {
                handleIdentifier();
                tokenCount++;
            } else if (Character.isDigit(current)) {
                handleNumber();
                tokenCount++;
            } else if (current == '"') {
                handleString();
                tokenCount++;
            } else if (current == '/') {
                handleComment();
            } else {
                handleOperatorOrDelimiter();
                tokenCount++;
            }
        }
        
        tokens.add(new Token(TokenType.EOF, "EOF", line, column));
        Logger.success("Análise léxica concluída: " + tokenCount + " tokens encontrados");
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
        tokens.add(new Token(TokenType.INTEGER_LITERAL, Integer.parseInt(lexeme), line, column - lexeme.length()));
    }
    
    private void handleString() {
        int start = position;
        position++; // pular aspas inicial
        column++;
        
        StringBuilder sb = new StringBuilder();
        while (position < input.length() && input.charAt(position) != '"') {
            sb.append(input.charAt(position));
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