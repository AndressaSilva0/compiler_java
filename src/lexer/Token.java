package lexer;

import parser.TokenType;

public class Token {
    public final TokenType type;
    public final Object value;
    public final int line;
    public final int column;
    
    public Token(TokenType type, Object value, int line, int column) {
        this.type = type;
        this.value = value;
        this.line = line;
        this.column = column;
    }
    
    public Token(TokenType type, String lexeme, int line, int column) {
        this.type = type;
        this.value = lexeme;
        this.line = line;
        this.column = column;
    }
    
    @Override
    public String toString() {
        return String.format("Token[%s, %s, line=%d, col=%d]", 
            type, value != null ? value : "null", line, column);
    }
}