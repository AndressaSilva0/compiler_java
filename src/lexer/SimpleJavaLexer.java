package lexer;

import java.util.*;

public class SimpleJavaLexer {
    private String input;
    private int position;
    private int line;
    private int column;
    
    public SimpleJavaLexer(String input) {
        this.input = input;
        this.position = 0;
        this.line = 1;
        this.column = 1;
    }
    
    public List<Token> tokenize() {
        List<Token> tokens = new ArrayList<>();
        
        System.out.println("🔍 [DEBUG] Iniciando análise léxica...");
        System.out.println("📄 [DEBUG] Entrada: " + input.substring(0, Math.min(50, input.length())) + (input.length() > 50 ? "..." : ""));
        
        while (position < input.length()) {
            char current = input.charAt(position);
            
            System.out.println("🔍 [DEBUG] Analisando caractere '" + current + "' na posição " + position + " (linha " + line + ", coluna " + column + ")");
            
            // Ignorar espaços em branco
            if (Character.isWhitespace(current)) {
                if (current == '\n') {
                    line++;
                    column = 1;
                } else {
                    column++;
                }
                position++;
                continue;
            }
            
            // Comentários de linha
            if (current == '/' && position + 1 < input.length() && input.charAt(position + 1) == '/') {
                skipLineComment();
                continue;
            }
            
            // Comentários de bloco
            if (current == '/' && position + 1 < input.length() && input.charAt(position + 1) == '*') {
                skipBlockComment();
                continue;
            }
            
            // Palavras reservadas e identificadores
            if (Character.isLetter(current) || current == '_') {
                String word = readWord();
                TokenType type = getKeywordType(word);
                System.out.println("✅ [DEBUG] Token encontrado: " + type + " = '" + word + "'");
                tokens.add(new Token(type, word, line, column - word.length()));
                continue;
            }
            
            // Números
            if (Character.isDigit(current)) {
                String number = readNumber();
                System.out.println("✅ [DEBUG] Token encontrado: INTEGER_LITERAL = '" + number + "'");
                tokens.add(new Token(TokenType.INTEGER_LITERAL, number, line, column - number.length()));
                continue;
            }
            
            // Strings
            if (current == '"') {
                String str = readString();
                System.out.println("✅ [DEBUG] Token encontrado: STRING_LITERAL = '" + str + "'");
                tokens.add(new Token(TokenType.STRING_LITERAL, str, line, column - str.length()));
                continue;
            }
            
            // Caracteres
            if (current == '\'') {
                String chr = readChar();
                tokens.add(new Token(TokenType.CHAR_LITERAL, chr, line, column - chr.length()));
                continue;
            }
            
            // Operadores e delimitadores
            Token token = readOperatorOrDelimiter();
            if (token != null) {
                System.out.println("✅ [DEBUG] Token encontrado: " + token.getType() + " = '" + token.getValue() + "'");
                tokens.add(token);
                continue;
            }
            
            // Token não reconhecido
            tokens.add(new Token(TokenType.ERROR, String.valueOf(current), line, column));
            position++;
            column++;
        }
        
        return tokens;
    }
    
    private void skipLineComment() {
        while (position < input.length() && input.charAt(position) != '\n') {
            position++;
        }
        if (position < input.length()) {
            position++;
            line++;
            column = 1;
        }
    }
    
    private void skipBlockComment() {
        position += 2; // Pular /*
        column += 2;
        
        while (position < input.length() - 1) {
            if (input.charAt(position) == '*' && input.charAt(position + 1) == '/') {
                position += 2;
                column += 2;
                return;
            }
            if (input.charAt(position) == '\n') {
                line++;
                column = 1;
            } else {
                column++;
            }
            position++;
        }
    }
    
    private String readWord() {
        StringBuilder word = new StringBuilder();
        while (position < input.length() && 
               (Character.isLetterOrDigit(input.charAt(position)) || input.charAt(position) == '_')) {
            word.append(input.charAt(position));
            position++;
            column++;
        }
        return word.toString();
    }
    
    private String readNumber() {
        StringBuilder number = new StringBuilder();
        while (position < input.length() && Character.isDigit(input.charAt(position))) {
            number.append(input.charAt(position));
            position++;
            column++;
        }
        return number.toString();
    }
    
    private String readString() {
        StringBuilder str = new StringBuilder();
        str.append('"');
        position++;
        column++;
        
        while (position < input.length() && input.charAt(position) != '"') {
            if (input.charAt(position) == '\\' && position + 1 < input.length()) {
                str.append(input.charAt(position));
                position++;
                column++;
                str.append(input.charAt(position));
                position++;
                column++;
            } else {
                str.append(input.charAt(position));
                position++;
                column++;
            }
        }
        
        if (position < input.length()) {
            str.append('"');
            position++;
            column++;
        }
        
        return str.toString();
    }
    
    private String readChar() {
        StringBuilder chr = new StringBuilder();
        chr.append('\'');
        position++;
        column++;
        
        while (position < input.length() && input.charAt(position) != '\'') {
            if (input.charAt(position) == '\\' && position + 1 < input.length()) {
                chr.append(input.charAt(position));
                position++;
                column++;
                chr.append(input.charAt(position));
                position++;
                column++;
            } else {
                chr.append(input.charAt(position));
                position++;
                column++;
            }
        }
        
        if (position < input.length()) {
            chr.append('\'');
            position++;
            column++;
        }
        
        return chr.toString();
    }
    
    private Token readOperatorOrDelimiter() {
        char current = input.charAt(position);
        int startColumn = column;
        
        // Operadores de 2 caracteres
        if (position + 1 < input.length()) {
            String twoChar = input.substring(position, position + 2);
            switch (twoChar) {
                case "==": position += 2; column += 2; return new Token(TokenType.EQUALS, twoChar, line, startColumn);
                case "!=": position += 2; column += 2; return new Token(TokenType.NOT_EQUALS, twoChar, line, startColumn);
                case "<=": position += 2; column += 2; return new Token(TokenType.LESS_EQUAL, twoChar, line, startColumn);
                case ">=": position += 2; column += 2; return new Token(TokenType.GREATER_EQUAL, twoChar, line, startColumn);
                case "&&": position += 2; column += 2; return new Token(TokenType.AND, twoChar, line, startColumn);
                case "||": position += 2; column += 2; return new Token(TokenType.OR, twoChar, line, startColumn);
                case "++": position += 2; column += 2; return new Token(TokenType.INCREMENT, twoChar, line, startColumn);
                case "--": position += 2; column += 2; return new Token(TokenType.DECREMENT, twoChar, line, startColumn);
                case "+=": position += 2; column += 2; return new Token(TokenType.PLUS_ASSIGN, twoChar, line, startColumn);
                case "-=": position += 2; column += 2; return new Token(TokenType.MINUS_ASSIGN, twoChar, line, startColumn);
                case "*=": position += 2; column += 2; return new Token(TokenType.MULTIPLY_ASSIGN, twoChar, line, startColumn);
                case "/=": position += 2; column += 2; return new Token(TokenType.DIVIDE_ASSIGN, twoChar, line, startColumn);
                case "%=": position += 2; column += 2; return new Token(TokenType.MODULO_ASSIGN, twoChar, line, startColumn);
            }
        }
        
        // Operadores de 1 caractere
        switch (current) {
            case '+': position++; column++; return new Token(TokenType.PLUS, "+", line, startColumn);
            case '-': position++; column++; return new Token(TokenType.MINUS, "-", line, startColumn);
            case '*': position++; column++; return new Token(TokenType.MULTIPLY, "*", line, startColumn);
            case '/': position++; column++; return new Token(TokenType.DIVIDE, "/", line, startColumn);
            case '%': position++; column++; return new Token(TokenType.MODULO, "%", line, startColumn);
            case '=': position++; column++; return new Token(TokenType.ASSIGN, "=", line, startColumn);
            case '<': position++; column++; return new Token(TokenType.LESS_THAN, "<", line, startColumn);
            case '>': position++; column++; return new Token(TokenType.GREATER_THAN, ">", line, startColumn);
            case '!': position++; column++; return new Token(TokenType.NOT, "!", line, startColumn);
            case '(': position++; column++; return new Token(TokenType.LEFT_PAREN, "(", line, startColumn);
            case ')': position++; column++; return new Token(TokenType.RIGHT_PAREN, ")", line, startColumn);
            case '{': position++; column++; return new Token(TokenType.LEFT_BRACE, "{", line, startColumn);
            case '}': position++; column++; return new Token(TokenType.RIGHT_BRACE, "}", line, startColumn);
            case '[': position++; column++; return new Token(TokenType.LEFT_BRACKET, "[", line, startColumn);
            case ']': position++; column++; return new Token(TokenType.RIGHT_BRACKET, "]", line, startColumn);
            case ';': position++; column++; return new Token(TokenType.SEMICOLON, ";", line, startColumn);
            case ',': position++; column++; return new Token(TokenType.COMMA, ",", line, startColumn);
            case '.': position++; column++; return new Token(TokenType.DOT, ".", line, startColumn);
            case ':': position++; column++; return new Token(TokenType.COLON, ":", line, startColumn);
            case '?': position++; column++; return new Token(TokenType.QUESTION, "?", line, startColumn);
        }
        
        return null;
    }
    
    private TokenType getKeywordType(String word) {
        switch (word) {
            case "class": return TokenType.CLASS;
            case "public": return TokenType.PUBLIC;
            case "static": return TokenType.STATIC;
            case "void": return TokenType.VOID;
            case "int": return TokenType.INT;
            case "String": return TokenType.STRING;
            case "if": return TokenType.IF;
            case "else": return TokenType.ELSE;
            case "while": return TokenType.WHILE;
            case "for": return TokenType.FOR;
            case "return": return TokenType.RETURN;
            case "boolean": return TokenType.BOOLEAN;
            case "true": return TokenType.TRUE;
            case "false": return TokenType.FALSE;
            case "new": return TokenType.NEW;
            case "this": return TokenType.THIS;
            case "super": return TokenType.SUPER;
            case "extends": return TokenType.EXTENDS;
            case "implements": return TokenType.IMPLEMENTS;
            case "private": return TokenType.PRIVATE;
            case "protected": return TokenType.PROTECTED;
            case "final": return TokenType.FINAL;
            case "abstract": return TokenType.ABSTRACT;
            case "interface": return TokenType.INTERFACE;
            case "package": return TokenType.PACKAGE;
            case "import": return TokenType.IMPORT;
            default: return TokenType.IDENTIFIER;
        }
    }
}
