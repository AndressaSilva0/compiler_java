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
    AND, OR,
    
    // Delimitadores
    LPAREN, RPAREN, LBRACE, RBRACE,
    LBRACKET, RBRACKET, SEMICOLON, COMMA, DOT,
    
    // Outros
    UNKNOWN, EOF
}
