%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

// Estrutura para token
typedef struct {
    int type;
    char* value;
    int line;
    int column;
} Token;

// Tipos de token
#define CLASS 1
#define PUBLIC 2
#define STATIC 3
#define VOID 4
#define INT 5
#define STRING 6
#define IF 7
#define ELSE 8
#define WHILE 9
#define FOR 10
#define RETURN 11
#define BOOLEAN 12
#define TRUE 13
#define FALSE 14
#define NEW 15
#define THIS 16
#define SUPER 17
#define EXTENDS 18
#define IMPLEMENTS 19
#define PRIVATE 20
#define PROTECTED 21
#define FINAL 22
#define ABSTRACT 23
#define INTERFACE 24
#define PACKAGE 25
#define IMPORT 26
#define IDENTIFIER 27
#define INTEGER_LITERAL 28
#define STRING_LITERAL 29
#define CHAR_LITERAL 30
#define PLUS 31
#define MINUS 32
#define MULTIPLY 33
#define DIVIDE 34
#define MODULO 35
#define ASSIGN 36
#define PLUS_ASSIGN 37
#define MINUS_ASSIGN 38
#define MULTIPLY_ASSIGN 39
#define DIVIDE_ASSIGN 40
#define MODULO_ASSIGN 41
#define EQUALS 42
#define NOT_EQUALS 43
#define LESS_THAN 44
#define GREATER_THAN 45
#define LESS_EQUAL 46
#define GREATER_EQUAL 47
#define AND 48
#define OR 49
#define NOT 50
#define INCREMENT 51
#define DECREMENT 52
#define LEFT_PAREN 53
#define RIGHT_PAREN 54
#define LEFT_BRACE 55
#define RIGHT_BRACE 56
#define LEFT_BRACKET 57
#define RIGHT_BRACKET 58
#define SEMICOLON 59
#define COMMA 60
#define DOT 61
#define COLON 62
#define QUESTION 63
#define ERROR 64

// Variáveis globais
int line = 1;
int column = 1;
%}

%option noyywrap
%option yylineno

%%

"class" { printf("CLASS\n"); }
"public" { printf("PUBLIC\n"); }
"static" { printf("STATIC\n"); }
"void" { printf("VOID\n"); }
"int" { printf("INT\n"); }
"String" { printf("STRING\n"); }
"if" { printf("IF\n"); }
"else" { printf("ELSE\n"); }
"while" { printf("WHILE\n"); }
"for" { printf("FOR\n"); }
"return" { printf("RETURN\n"); }
"boolean" { printf("BOOLEAN\n"); }
"true" { printf("TRUE\n"); }
"false" { printf("FALSE\n"); }
"new" { printf("NEW\n"); }
"this" { printf("THIS\n"); }
"super" { printf("SUPER\n"); }
"extends" { printf("EXTENDS\n"); }
"implements" { printf("IMPLEMENTS\n"); }
"private" { printf("PRIVATE\n"); }
"protected" { printf("PROTECTED\n"); }
"final" { printf("FINAL\n"); }
"abstract" { printf("ABSTRACT\n"); }
"interface" { printf("INTERFACE\n"); }
"package" { printf("PACKAGE\n"); }
"import" { printf("IMPORT\n"); }

[a-zA-Z_][a-zA-Z0-9_]* { printf("IDENTIFIER(%s)\n", yytext); }

[0-9]+ { printf("INTEGER_LITERAL(%s)\n", yytext); }
\"([^\"\\]|\\.)*\" { printf("STRING_LITERAL(%s)\n", yytext); }
\'([^\'\\]|\\.)\' { printf("CHAR_LITERAL(%s)\n", yytext); }

"+" { printf("PLUS\n"); }
"-" { printf("MINUS\n"); }
"*" { printf("MULTIPLY\n"); }
"/" { printf("DIVIDE\n"); }
"%" { printf("MODULO\n"); }
"=" { printf("ASSIGN\n"); }
"+=" { printf("PLUS_ASSIGN\n"); }
"-=" { printf("MINUS_ASSIGN\n"); }
"*=" { printf("MULTIPLY_ASSIGN\n"); }
"/=" { printf("DIVIDE_ASSIGN\n"); }
"%=" { printf("MODULO_ASSIGN\n"); }

"==" { printf("EQUALS\n"); }
"!=" { printf("NOT_EQUALS\n"); }
"<" { printf("LESS_THAN\n"); }
">" { printf("GREATER_THAN\n"); }
"<=" { printf("LESS_EQUAL\n"); }
">=" { printf("GREATER_EQUAL\n"); }

"&&" { printf("AND\n"); }
"||" { printf("OR\n"); }
"!" { printf("NOT\n"); }

"++" { printf("INCREMENT\n"); }
"--" { printf("DECREMENT\n"); }

"(" { printf("LEFT_PAREN\n"); }
")" { printf("RIGHT_PAREN\n"); }
"{" { printf("LEFT_BRACE\n"); }
"}" { printf("RIGHT_BRACE\n"); }
"[" { printf("LEFT_BRACKET\n"); }
"]" { printf("RIGHT_BRACKET\n"); }
";" { printf("SEMICOLON\n"); }
"," { printf("COMMA\n"); }
"." { printf("DOT\n"); }
":" { printf("COLON\n"); }
"?" { printf("QUESTION\n"); }

"//"[^\r\n]* { /* Ignorar comentários de linha */ }
"/*" { /* Ignorar comentários de bloco */ }
"*/" { /* Ignorar comentários de bloco */ }
[ \t\r\n\f]+ { /* Ignorar espaços em branco */ }

. { printf("ERROR: Token não reconhecido '%s'\n", yytext); }

%%

int main(int argc, char *argv[]) {
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            fprintf(stderr, "Erro ao abrir arquivo: %s\n", argv[1]);
            return 1;
        }
    }
    
    yylex();
    
    if (yyin != stdin) {
        fclose(yyin);
    }
    
    return 0;
}