%{
package parser;
import java.util.*;
import lexer.*;
import semantic.*;
%}

%union {
    int intVal;
    float floatVal;
    String strVal;
    boolean boolVal;
    char charVal;
    ASTNode node;
    List<ASTNode> nodeList;
}

%token <strVal> IDENTIFIER
%token <intVal> INTEGER_LITERAL
%token <floatVal> FLOAT_LITERAL
%token <strVal> STRING_LITERAL
%token <charVal> CHAR_LITERAL
%token <boolVal> BOOLEAN_LITERAL
%token NULL_LITERAL

%token PUBLIC CLASS STATIC VOID INT BOOLEAN STRING
%token IF ELSE WHILE FOR RETURN NEW THIS
%token ABSTRACT EXTENDS

%token PLUS MINUS MULTIPLY DIVIDE
%token ASSIGN EQUALS NOT_EQUALS LESS_THAN GREATER_THAN LESS_EQUALS GREATER_EQUALS
%token AND OR NOT
%token LPAREN RPAREN LBRACE RBRACE LBRACKET RBRACKET SEMICOLON COMMA DOT

%type <node> program classDeclaration mainMethod methodDeclaration
%type <node> statement expression statementBlock
%type <node> variableDeclaration ifStatement whileStatement forStatement
%type <node> returnStatement expressionStatement
%type <node> assignment methodCall objectCreation
%type <node> binaryExpression unaryExpression literal
%type <nodeList> statementList parameterList argumentList

%start program

%%

program: classDeclaration
        { $$ = new ASTNode("Program", $1); }
        ;

classDeclaration: PUBLIC CLASS IDENTIFIER LBRACE mainMethod RBRACE
                { $$ = new ASTNode("ClassDeclaration", $3, $5); }
                ;

mainMethod: PUBLIC STATIC VOID IDENTIFIER LPAREN STRING LBRACKET RBRACKET IDENTIFIER RPAREN statementBlock
          { $$ = new ASTNode("MainMethod", $4, $9, $11); }
          ;

statementBlock: LBRACE statementList RBRACE
              { $$ = new ASTNode("Block", $2); }
              | LBRACE RBRACE
              { $$ = new ASTNode("Block", new ArrayList<>()); }
              ;

statementList: statement
             { 
                 List<ASTNode> list = new ArrayList<>();
                 list.add($1);
                 $$ = list;
             }
             | statementList statement
             { $1.add($2); $$ = $1; }
             ;

statement: variableDeclaration SEMICOLON
         { $$ = $1; }
         | expressionStatement SEMICOLON
         { $$ = $1; }
         | ifStatement
         { $$ = $1; }
         | whileStatement
         { $$ = $1; }
         | forStatement
         { $$ = $1; }
         | returnStatement SEMICOLON
         { $$ = $1; }
         | statementBlock
         { $$ = $1; }
         ;

variableDeclaration: type IDENTIFIER
                   { $$ = new ASTNode("VarDecl", $1, $2); }
                   | type IDENTIFIER ASSIGN expression
                   { $$ = new ASTNode("VarDecl", $1, $2, $4); }
                   ;

type: INT    { $$ = new ASTNode("Type", "int"); }
    | BOOLEAN { $$ = new ASTNode("Type", "boolean"); }
    | STRING  { $$ = new ASTNode("Type", "String"); }
    ;

expressionStatement: expression
                   { $$ = new ASTNode("ExpressionStmt", $1); }
                   ;

ifStatement: IF LPAREN expression RPAREN statement
           { $$ = new ASTNode("IfStmt", $3, $5); }
           | IF LPAREN expression RPAREN statement ELSE statement
           { $$ = new ASTNode("IfStmt", $3, $5, $7); }
           ;

whileStatement: WHILE LPAREN expression RPAREN statement
              { $$ = new ASTNode("WhileStmt", $3, $5); }
              ;

forStatement: FOR LPAREN variableDeclaration SEMICOLON expression SEMICOLON expression RPAREN statement
            { $$ = new ASTNode("ForStmt", $3, $5, $7, $9); }
            ;

returnStatement: RETURN
               { $$ = new ASTNode("ReturnStmt"); }
               | RETURN expression
               { $$ = new ASTNode("ReturnStmt", $2); }
               ;

expression: assignment
          | methodCall
          | objectCreation
          | binaryExpression
          | unaryExpression
          | literal
          | IDENTIFIER
          { $$ = new ASTNode("Identifier", $1); }
          ;

assignment: IDENTIFIER ASSIGN expression
          { $$ = new ASTNode("Assignment", $1, $3); }
          ;

methodCall: IDENTIFIER LPAREN argumentList RPAREN
          { $$ = new ASTNode("MethodCall", $1, $3); }
          | IDENTIFIER DOT IDENTIFIER LPAREN argumentList RPAREN
          { $$ = new ASTNode("MethodCall", $1, $3, $5); }
          ;

objectCreation: NEW IDENTIFIER LPAREN argumentList RPAREN
              { $$ = new ASTNode("NewObject", $2, $4); }
              ;

argumentList: /* empty */
            { $$ = new ArrayList<>(); }
            | expression
            {
                List<ASTNode> list = new ArrayList<>();
                list.add($1);
                $$ = list;
            }
            | argumentList COMMA expression
            { $1.add($3); $$ = $1; }
            ;

binaryExpression: expression PLUS expression
                { $$ = new ASTNode("BinaryOp", "+", $1, $3); }
                | expression MINUS expression
                { $$ = new ASTNode("BinaryOp", "-", $1, $3); }
                | expression MULTIPLY expression
                { $$ = new ASTNode("BinaryOp", "*", $1, $3); }
                | expression DIVIDE expression
                { $$ = new ASTNode("BinaryOp", "/", $1, $3); }
                | expression EQUALS expression
                { $$ = new ASTNode("BinaryOp", "==", $1, $3); }
                | expression NOT_EQUALS expression
                { $$ = new ASTNode("BinaryOp", "!=", $1, $3); }
                | expression LESS_THAN expression
                { $$ = new ASTNode("BinaryOp", "<", $1, $3); }
                | expression GREATER_THAN expression
                { $$ = new ASTNode("BinaryOp", ">", $1, $3); }
                | expression AND expression
                { $$ = new ASTNode("BinaryOp", "&&", $1, $3); }
                | expression OR expression
                { $$ = new ASTNode("BinaryOp", "||", $1, $3); }
                ;

unaryExpression: NOT expression
               { $$ = new ASTNode("UnaryOp", "!", $2); }
               | MINUS expression
               { $$ = new ASTNode("UnaryOp", "-", $2); }
               ;

literal: INTEGER_LITERAL
       { $$ = new ASTNode("IntLiteral", $1); }
       | FLOAT_LITERAL
       { $$ = new ASTNode("FloatLiteral", $1); }
       | STRING_LITERAL
       { $$ = new ASTNode("StringLiteral", $1); }
       | BOOLEAN_LITERAL
       { $$ = new ASTNode("BooleanLiteral", $1); }
       | CHAR_LITERAL
       { $$ = new ASTNode("CharLiteral", $1); }
       | NULL_LITERAL
       { $$ = new ASTNode("NullLiteral"); }
       ;

%%