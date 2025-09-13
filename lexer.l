%{
    #include <stdio.h>
%}

%option noyywrap

DIGITO      [0-9]
LETRA       [a-zA-Z]
IDENT       {LETRA}({LETRA}|{DIGITO}|_)*

%%

"int"           { printf("PALAVRA RESERVADA (int)\n"); }
"float"         { printf("PALAVRA RESERVADA (float)\n"); }
"double"        { printf("PALAVRA RESERVADA (double)\n"); }
"char"          { printf("PALAVRA RESERVADA (char)\n"); }
"boolean"       { printf("PALAVRA RESERVADA (boolean)\n"); }
"if"            { printf("PALAVRA RESERVADA (if)\n"); }
"else"          { printf("PALAVRA RESERVADA (else)\n"); }
"while"         { printf("PALAVRA RESERVADA (while)\n"); }
"for"           { printf("PALAVRA RESERVADA (for)\n"); }
"return"        { printf("PALAVRA RESERVADA (return)\n"); }
"class"         { printf("PALAVRA RESERVADA (class)\n"); }
"public"        { printf("PALAVRA RESERVADA (public)\n"); }
"private"       { printf("PALAVRA RESERVADA (private)\n"); }
"void"          { printf("PALAVRA RESERVADA (void)\n"); }
"new"           { printf("PALAVRA RESERVADA (new)\n"); }
"print"         { printf("PALAVRA RESERVADA (print)\n"); }
"scan"          { printf("PALAVRA RESERVADA (scan)\n"); }

{DIGITO}+       { printf("NUMERO INTEIRO (%s)\n", yytext); }
{DIGITO}+"."{DIGITO}+  { printf("NUMERO DECIMAL (%s)\n", yytext); }
{IDENT}         { printf("IDENTIFICADOR (%s)\n", yytext); }

"=="            { printf("OPERADOR RELACIONAL (==)\n"); }
"!="            { printf("OPERADOR RELACIONAL (!=)\n"); }
">="            { printf("OPERADOR RELACIONAL (>=)\n"); }
"<="            { printf("OPERADOR RELACIONAL (<=)\n"); }
">"             { printf("OPERADOR RELACIONAL (>)\n"); }
"<"             { printf("OPERADOR RELACIONAL (<)\n"); }

"&&"            { printf("OPERADOR LOGICO (&&)\n"); }
"||"            { printf("OPERADOR LOGICO (||)\n"); }
"!"             { printf("OPERADOR LOGICO (!)\n"); }

"="             { printf("OPERADOR ATRIBUICAO (=)\n"); }
"+"             { printf("OPERADOR ARITMETICO (+)\n"); }
"-"             { printf("OPERADOR ARITMETICO (-)\n"); }
"*"             { printf("OPERADOR ARITMETICO (*)\n"); }
"/"             { printf("OPERADOR ARITMETICO (/)\n"); }

"("             { printf("DELIMITADOR '('\n"); }
")"             { printf("DELIMITADOR ')'\n"); }
"{"             { printf("DELIMITADOR '{'\n"); }
"}"             { printf("DELIMITADOR '}'\n"); }
";"             { printf("DELIMITADOR ';'\n"); }
","             { printf("DELIMITADOR ','\n"); }

[ \t\n]+        ;   /* ignora espaços, tabs e quebras de linha */
.               { printf("CARACTERE NAO RECONHECIDO (%s)\n", yytext); }

%%

int main() {
    yylex();
    return 0;
}
