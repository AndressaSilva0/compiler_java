%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

// Estrutura para nó da AST
typedef struct ASTNode {
    char* type;
    char* value;
    struct ASTNode** children;
    int childCount;
    int line;
    int column;
} ASTNode;

// Função para criar nó da AST
ASTNode* createASTNode(char* type, char* value) {
    ASTNode* node = (ASTNode*)malloc(sizeof(ASTNode));
    node->type = strdup(type);
    node->value = value ? strdup(value) : NULL;
    node->children = NULL;
    node->childCount = 0;
    node->line = 0;
    node->column = 0;
    return node;
}

// Função para adicionar filho
void addChild(ASTNode* parent, ASTNode* child) {
    if (!parent || !child) return;
    
    parent->childCount++;
    parent->children = (ASTNode**)realloc(parent->children, 
                                        parent->childCount * sizeof(ASTNode*));
    parent->children[parent->childCount - 1] = child;
}

// Função para imprimir AST
void printAST(ASTNode* node, int depth) {
    if (!node) return;
    
    for (int i = 0; i < depth; i++) {
        printf("  ");
    }
    printf("├─ %s", node->type);
    if (node->value) {
        printf(": %s", node->value);
    }
    printf("\n");
    
    for (int i = 0; i < node->childCount; i++) {
        printAST(node->children[i], depth + 1);
    }
}
%}

// Declaração de tokens
%token CLASS PUBLIC STATIC VOID INT STRING IF ELSE WHILE FOR RETURN
%token BOOLEAN TRUE FALSE NEW THIS SUPER EXTENDS IMPLEMENTS
%token PRIVATE PROTECTED FINAL ABSTRACT INTERFACE PACKAGE IMPORT
%token IDENTIFIER INTEGER_LITERAL STRING_LITERAL CHAR_LITERAL
%token PLUS MINUS MULTIPLY DIVIDE MODULO ASSIGN
%token PLUS_ASSIGN MINUS_ASSIGN MULTIPLY_ASSIGN DIVIDE_ASSIGN MODULO_ASSIGN
%token EQUALS NOT_EQUALS LESS_THAN GREATER_THAN LESS_EQUAL GREATER_EQUAL
%token AND OR NOT INCREMENT DECREMENT
%token LEFT_PAREN RIGHT_PAREN LEFT_BRACE RIGHT_BRACE
%token LEFT_BRACKET RIGHT_BRACKET SEMICOLON COMMA DOT COLON QUESTION
%token ERROR

%start compilation_unit

%%

compilation_unit:
    class_declaration
    {
        $$ = $1;
        printf("AST construída com sucesso!\n");
        printAST($$, 0);
    }
    ;

class_declaration:
    modifiers CLASS IDENTIFIER class_body
    {
        $$ = createASTNode("ClassDeclaration", NULL);
        addChild($$, $1);
        addChild($$, createASTNode("ClassName", $3));
        addChild($$, $4);
    }
    ;

modifiers:
    modifier modifiers
    {
        $$ = createASTNode("Modifiers", NULL);
        addChild($$, $1);
        addChild($$, $2);
    }
    | modifier
    {
        $$ = createASTNode("Modifiers", NULL);
        addChild($$, $1);
    }
    | /* empty */
    {
        $$ = createASTNode("Modifiers", "empty");
    }
    ;

modifier:
    PUBLIC { $$ = createASTNode("Modifier", "public"); }
    | PRIVATE { $$ = createASTNode("Modifier", "private"); }
    | PROTECTED { $$ = createASTNode("Modifier", "protected"); }
    | STATIC { $$ = createASTNode("Modifier", "static"); }
    | FINAL { $$ = createASTNode("Modifier", "final"); }
    | ABSTRACT { $$ = createASTNode("Modifier", "abstract"); }
    ;

class_body:
    LEFT_BRACE class_members RIGHT_BRACE
    {
        $$ = createASTNode("ClassBody", NULL);
        addChild($$, $2);
    }
    ;

class_members:
    class_member class_members
    {
        $$ = createASTNode("ClassMembers", NULL);
        addChild($$, $1);
        addChild($$, $2);
    }
    | class_member
    {
        $$ = createASTNode("ClassMembers", NULL);
        addChild($$, $1);
    }
    | /* empty */
    {
        $$ = createASTNode("ClassMembers", "empty");
    }
    ;

class_member:
    method_declaration
    {
        $$ = $1;
    }
    | field_declaration
    {
        $$ = $1;
    }
    ;

method_declaration:
    modifiers type IDENTIFIER LEFT_PAREN parameter_list RIGHT_PAREN block
    {
        $$ = createASTNode("MethodDeclaration", NULL);
        addChild($$, $1);
        addChild($$, $2);
        addChild($$, createASTNode("MethodName", $3));
        addChild($$, $5);
        addChild($$, $7);
    }
    ;

field_declaration:
    modifiers type IDENTIFIER array_dimensions SEMICOLON
    {
        $$ = createASTNode("FieldDeclaration", NULL);
        addChild($$, $1);
        addChild($$, $2);
        addChild($$, createASTNode("VariableName", $3));
        addChild($$, $4);
    }
    ;

type:
    primitive_type
    {
        $$ = $1;
    }
    | reference_type
    {
        $$ = $1;
    }
    ;

primitive_type:
    INT { $$ = createASTNode("PrimitiveType", "int"); }
    | BOOLEAN { $$ = createASTNode("PrimitiveType", "boolean"); }
    | STRING { $$ = createASTNode("PrimitiveType", "String"); }
    | VOID { $$ = createASTNode("PrimitiveType", "void"); }
    ;

reference_type:
    IDENTIFIER
    {
        $$ = createASTNode("ReferenceType", $1);
    }
    ;

array_dimensions:
    array_dimension array_dimensions
    {
        $$ = createASTNode("ArrayDimensions", NULL);
        addChild($$, $1);
        addChild($$, $2);
    }
    | array_dimension
    {
        $$ = createASTNode("ArrayDimensions", NULL);
        addChild($$, $1);
    }
    | /* empty */
    {
        $$ = createASTNode("ArrayDimensions", "empty");
    }
    ;

array_dimension:
    LEFT_BRACKET RIGHT_BRACKET
    {
        $$ = createASTNode("ArrayDimension", "[]");
    }
    ;

parameter_list:
    parameter parameter_list_tail
    {
        $$ = createASTNode("ParameterList", NULL);
        addChild($$, $1);
        addChild($$, $2);
    }
    | /* empty */
    {
        $$ = createASTNode("ParameterList", "empty");
    }
    ;

parameter_list_tail:
    COMMA parameter parameter_list_tail
    {
        $$ = createASTNode("ParameterListTail", NULL);
        addChild($$, $2);
        addChild($$, $3);
    }
    | /* empty */
    {
        $$ = createASTNode("ParameterListTail", "empty");
    }
    ;

parameter:
    type IDENTIFIER
    {
        $$ = createASTNode("Parameter", NULL);
        addChild($$, $1);
        addChild($$, createASTNode("ParameterName", $2));
    }
    ;

block:
    LEFT_BRACE statements RIGHT_BRACE
    {
        $$ = createASTNode("Block", NULL);
        addChild($$, $2);
    }
    ;

statements:
    statement statements
    {
        $$ = createASTNode("Statements", NULL);
        addChild($$, $1);
        addChild($$, $2);
    }
    | statement
    {
        $$ = createASTNode("Statements", NULL);
        addChild($$, $1);
    }
    | /* empty */
    {
        $$ = createASTNode("Statements", "empty");
    }
    ;

statement:
    if_statement
    {
        $$ = $1;
    }
    | while_statement
    {
        $$ = $1;
    }
    | for_statement
    {
        $$ = $1;
    }
    | return_statement
    {
        $$ = $1;
    }
    | expression_statement
    {
        $$ = $1;
    }
    | block
    {
        $$ = $1;
    }
    ;

if_statement:
    IF LEFT_PAREN expression RIGHT_PAREN statement else_clause
    {
        $$ = createASTNode("IfStatement", NULL);
        addChild($$, $3);
        addChild($$, $5);
        addChild($$, $6);
    }
    ;

else_clause:
    ELSE statement
    {
        $$ = createASTNode("ElseClause", NULL);
        addChild($$, $2);
    }
    | /* empty */
    {
        $$ = createASTNode("ElseClause", "empty");
    }
    ;

while_statement:
    WHILE LEFT_PAREN expression RIGHT_PAREN statement
    {
        $$ = createASTNode("WhileStatement", NULL);
        addChild($$, $3);
        addChild($$, $5);
    }
    ;

for_statement:
    FOR LEFT_PAREN for_init SEMICOLON for_condition SEMICOLON for_update RIGHT_PAREN statement
    {
        $$ = createASTNode("ForStatement", NULL);
        addChild($$, $3);
        addChild($$, $5);
        addChild($$, $7);
        addChild($$, $9);
    }
    ;

for_init:
    expression
    {
        $$ = $1;
    }
    | /* empty */
    {
        $$ = createASTNode("ForInit", "empty");
    }
    ;

for_condition:
    expression
    {
        $$ = $1;
    }
    | /* empty */
    {
        $$ = createASTNode("ForCondition", "empty");
    }
    ;

for_update:
    expression
    {
        $$ = $1;
    }
    | /* empty */
    {
        $$ = createASTNode("ForUpdate", "empty");
    }
    ;

return_statement:
    RETURN expression SEMICOLON
    {
        $$ = createASTNode("ReturnStatement", NULL);
        addChild($$, $2);
    }
    | RETURN SEMICOLON
    {
        $$ = createASTNode("ReturnStatement", NULL);
    }
    ;

expression_statement:
    expression SEMICOLON
    {
        $$ = createASTNode("ExpressionStatement", NULL);
        addChild($$, $1);
    }
    ;

expression:
    assignment_expression
    {
        $$ = $1;
    }
    ;

assignment_expression:
    logical_or_expression
    {
        $$ = $1;
    }
    | IDENTIFIER ASSIGN assignment_expression
    {
        $$ = createASTNode("Assignment", NULL);
        addChild($$, createASTNode("Identifier", $1));
        addChild($$, createASTNode("Operator", "="));
        addChild($$, $3);
    }
    ;

logical_or_expression:
    logical_and_expression
    {
        $$ = $1;
    }
    | logical_or_expression OR logical_and_expression
    {
        $$ = createASTNode("BinaryExpression", NULL);
        addChild($$, $1);
        addChild($$, createASTNode("Operator", "||"));
        addChild($$, $3);
    }
    ;

logical_and_expression:
    equality_expression
    {
        $$ = $1;
    }
    | logical_and_expression AND equality_expression
    {
        $$ = createASTNode("BinaryExpression", NULL);
        addChild($$, $1);
        addChild($$, createASTNode("Operator", "&&"));
        addChild($$, $3);
    }
    ;

equality_expression:
    relational_expression
    {
        $$ = $1;
    }
    | equality_expression EQUALS relational_expression
    {
        $$ = createASTNode("BinaryExpression", NULL);
        addChild($$, $1);
        addChild($$, createASTNode("Operator", "=="));
        addChild($$, $3);
    }
    | equality_expression NOT_EQUALS relational_expression
    {
        $$ = createASTNode("BinaryExpression", NULL);
        addChild($$, $1);
        addChild($$, createASTNode("Operator", "!="));
        addChild($$, $3);
    }
    ;

relational_expression:
    additive_expression
    {
        $$ = $1;
    }
    | relational_expression LESS_THAN additive_expression
    {
        $$ = createASTNode("BinaryExpression", NULL);
        addChild($$, $1);
        addChild($$, createASTNode("Operator", "<"));
        addChild($$, $3);
    }
    | relational_expression GREATER_THAN additive_expression
    {
        $$ = createASTNode("BinaryExpression", NULL);
        addChild($$, $1);
        addChild($$, createASTNode("Operator", ">"));
        addChild($$, $3);
    }
    | relational_expression LESS_EQUAL additive_expression
    {
        $$ = createASTNode("BinaryExpression", NULL);
        addChild($$, $1);
        addChild($$, createASTNode("Operator", "<="));
        addChild($$, $3);
    }
    | relational_expression GREATER_EQUAL additive_expression
    {
        $$ = createASTNode("BinaryExpression", NULL);
        addChild($$, $1);
        addChild($$, createASTNode("Operator", ">="));
        addChild($$, $3);
    }
    ;

additive_expression:
    multiplicative_expression
    {
        $$ = $1;
    }
    | additive_expression PLUS multiplicative_expression
    {
        $$ = createASTNode("BinaryExpression", NULL);
        addChild($$, $1);
        addChild($$, createASTNode("Operator", "+"));
        addChild($$, $3);
    }
    | additive_expression MINUS multiplicative_expression
    {
        $$ = createASTNode("BinaryExpression", NULL);
        addChild($$, $1);
        addChild($$, createASTNode("Operator", "-"));
        addChild($$, $3);
    }
    ;

multiplicative_expression:
    unary_expression
    {
        $$ = $1;
    }
    | multiplicative_expression MULTIPLY unary_expression
    {
        $$ = createASTNode("BinaryExpression", NULL);
        addChild($$, $1);
        addChild($$, createASTNode("Operator", "*"));
        addChild($$, $3);
    }
    | multiplicative_expression DIVIDE unary_expression
    {
        $$ = createASTNode("BinaryExpression", NULL);
        addChild($$, $1);
        addChild($$, createASTNode("Operator", "/"));
        addChild($$, $3);
    }
    | multiplicative_expression MODULO unary_expression
    {
        $$ = createASTNode("BinaryExpression", NULL);
        addChild($$, $1);
        addChild($$, createASTNode("Operator", "%"));
        addChild($$, $3);
    }
    ;

unary_expression:
    postfix_expression
    {
        $$ = $1;
    }
    | PLUS unary_expression
    {
        $$ = createASTNode("UnaryExpression", NULL);
        addChild($$, createASTNode("Operator", "+"));
        addChild($$, $2);
    }
    | MINUS unary_expression
    {
        $$ = createASTNode("UnaryExpression", NULL);
        addChild($$, createASTNode("Operator", "-"));
        addChild($$, $2);
    }
    | NOT unary_expression
    {
        $$ = createASTNode("UnaryExpression", NULL);
        addChild($$, createASTNode("Operator", "!"));
        addChild($$, $2);
    }
    ;

postfix_expression:
    primary_expression
    {
        $$ = $1;
    }
    | postfix_expression INCREMENT
    {
        $$ = createASTNode("PostfixExpression", NULL);
        addChild($$, $1);
        addChild($$, createASTNode("Operator", "++"));
    }
    | postfix_expression DECREMENT
    {
        $$ = createASTNode("PostfixExpression", NULL);
        addChild($$, $1);
        addChild($$, createASTNode("Operator", "--"));
    }
    ;

primary_expression:
    INTEGER_LITERAL
    {
        $$ = createASTNode("Literal", $1);
    }
    | STRING_LITERAL
    {
        $$ = createASTNode("Literal", $1);
    }
    | CHAR_LITERAL
    {
        $$ = createASTNode("Literal", $1);
    }
    | TRUE
    {
        $$ = createASTNode("Literal", "true");
    }
    | FALSE
    {
        $$ = createASTNode("Literal", "false");
    }
    | IDENTIFIER
    {
        $$ = createASTNode("Identifier", $1);
    }
    | LEFT_PAREN expression RIGHT_PAREN
    {
        $$ = $2;
    }
    ;

%%

int yyerror(char *s) {
    printf("Erro de parsing: %s\n", s);
    return 0;
}

int main(int argc, char *argv[]) {
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            fprintf(stderr, "Erro ao abrir arquivo: %s\n", argv[1]);
            return 1;
        }
    }
    
    yyparse();
    
    if (yyin != stdin) {
        fclose(yyin);
    }
    
    return 0;
}