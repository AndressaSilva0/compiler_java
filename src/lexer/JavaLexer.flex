%{
package lexer;
import java.util.*;
import parser.TokenType;
%}

%class JavaLexer
%type Token
%unicode
%line
%column

%{
    private Token token(TokenType type) {
        return new Token(type, yytext(), yyline, yycolumn);
    }
    
    private Token token(TokenType type, Object value) {
        return new Token(type, value, yyline, yycolumn);
    }
%}

LineTerminator = \r|\n|\r\n
WhiteSpace = {LineTerminator} | [ \t\f]

Digit = [0-9]
Letter = [a-zA-Z_]
Identifier = {Letter} ({Letter} | {Digit})*

IntegerLiteral = {Digit}+
FloatLiteral = {Digit}+ "." {Digit}*
StringLiteral = \" ([^\"\\] | \\[\\\"nt])* \"
CharLiteral = \' ([^\'\\] | \\[\\\'nt])\'

%%

/* Palavras reservadas */
"abstract"     { return token(TokenType.ABSTRACT); }
"boolean"      { return token(TokenType.BOOLEAN); }
"break"        { return token(TokenType.BREAK); }
"class"        { return token(TokenType.CLASS); }
"else"         { return token(TokenType.ELSE); }
"extends"      { return token(TokenType.EXTENDS); }
"false"        { return token(TokenType.BOOLEAN_LITERAL, false); }
"for"          { return token(TokenType.FOR); }
"if"           { return token(TokenType.IF); }
"int"          { return token(TokenType.INT); }
"new"          { return token(TokenType.NEW); }
"null"         { return token(TokenType.NULL_LITERAL); }
"public"       { return token(TokenType.PUBLIC); }
"return"       { return token(TokenType.RETURN); }
"static"       { return token(TokenType.STATIC); }
"String"       { return token(TokenType.STRING); }
"this"         { return token(TokenType.THIS); }
"true"         { return token(TokenType.BOOLEAN_LITERAL, true); }
"void"         { return token(TokenType.VOID); }
"while"        { return token(TokenType.WHILE); }

/* Literais */
{IntegerLiteral} { return token(TokenType.INTEGER_LITERAL, Integer.parseInt(yytext())); }
{FloatLiteral}   { return token(TokenType.FLOAT_LITERAL, Float.parseFloat(yytext())); }
{StringLiteral}  { 
    String str = yytext().substring(1, yytext().length() - 1);
    return token(TokenType.STRING_LITERAL, str); 
}
{CharLiteral}    { 
    char ch = yytext().charAt(1);
    return token(TokenType.CHAR_LITERAL, ch); 
}

/* Identificadores */
{Identifier}    { return token(TokenType.IDENTIFIER, yytext()); }

/* Operadores */
"+"             { return token(TokenType.PLUS); }
"-"             { return token(TokenType.MINUS); }
"*"             { return token(TokenType.MULTIPLY); }
"/"             { return token(TokenType.DIVIDE); }
"="             { return token(TokenType.ASSIGN); }
"=="            { return token(TokenType.EQUALS); }
"!="            { return token(TokenType.NOT_EQUALS); }
"<"             { return token(TokenType.LESS_THAN); }
">"             { return token(TokenType.GREATER_THAN); }
"<="            { return token(TokenType.LESS_EQUALS); }
">="            { return token(TokenType.GREATER_EQUALS); }
"&&"            { return token(TokenType.AND); }
"||"            { return token(TokenType.OR); }
"!"             { return token(TokenType.NOT); }

/* Delimitadores */
"("             { return token(TokenType.LPAREN); }
")"             { return token(TokenType.RPAREN); }
"{"             { return token(TokenType.LBRACE); }
"}"             { return token(TokenType.RBRACE); }
"["             { return token(TokenType.LBRACKET); }
"]"             { return token(TokenType.RBRACKET); }
";"             { return token(TokenType.SEMICOLON); }
","             { return token(TokenType.COMMA); }
"."             { return token(TokenType.DOT); }

/* Comentários e whitespace */
"//".*          { /* Ignorar comentários de linha */ }
"/*" ~"*/"      { /* Ignorar comentários de bloco */ }
{WhiteSpace}    { /* Ignorar whitespace */ }

/* Erro */
.               { throw new RuntimeException("Caractere inválido: '" + yytext() + "' na linha " + yyline + ", coluna " + yycolumn); }

%%