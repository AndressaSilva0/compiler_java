package semantic;

import parser.ASTNode;
import java.util.*;
import util.Logger;

public class TypeChecker {
    private SymbolTable symbolTable;
    private final List<String> errors;
    
    public TypeChecker() {
        this.symbolTable = new SymbolTable();
        this.errors = new ArrayList<>();
        initializeBuiltinTypes();
    }
    
    private void initializeBuiltinTypes() {
        symbolTable.addSymbol("System", "class", SymbolTable.SymbolKind.CLASS);
        symbolTable.addSymbol("out", "PrintStream", SymbolTable.SymbolKind.VARIABLE);
        symbolTable.addSymbol("println", "void", SymbolTable.SymbolKind.METHOD);
    }
    
    public List<String> check(ASTNode node) {
        Logger.debug("Iniciando análise semântica...");
        errors.clear();
        visit(node);
        
        if (errors.isEmpty()) {
            Logger.success("Análise semântica concluída sem erros");
        } else {
            Logger.warn("Análise semântica concluída com " + errors.size() + " erros:");
            for (String error : errors) {
                Logger.error("  • " + error);
            }
        }
        
        return new ArrayList<>(errors);
    }
    
    private String visit(ASTNode node) {
        if (node == null) return "void";
        
        switch (node.type) {
            case "Program":
                return visitProgram(node);
            case "ClassDeclaration":
                return visitClassDeclaration(node);
            case "MainMethod":
                return visitMainMethod(node);
            case "VarDecl":
                return visitVarDeclaration(node);
            case "Assignment":
                return visitAssignment(node);
            case "MethodCall":
                return visitMethodCall(node);
            case "BinaryOp":
                return visitBinaryOp(node);
            case "IfStmt":
                return visitIfStatement(node);
            case "WhileStmt":
                return visitWhileStatement(node);
            case "Block":
                return visitBlock(node);
            case "Identifier":
                return visitIdentifier(node);
            case "IntLiteral":
                return "int";
            case "FloatLiteral":
                return "float";
            case "StringLiteral":
                return "String";
            case "BooleanLiteral":
                return "boolean";
            default:
                return "unknown";
        }
    }
    
    private String visitProgram(ASTNode node) {
        for (Object child : node.children) {
            if (child instanceof ASTNode) {
                visit((ASTNode) child);
            }
        }
        return "void";
    }
    
    private String visitClassDeclaration(ASTNode node) {
        String className = (String) node.children.get(0);
        symbolTable.addSymbol(className, "class", SymbolTable.SymbolKind.CLASS);
        
        if (node.children.size() > 1 && node.children.get(1) instanceof ASTNode) {
            visit((ASTNode) node.children.get(1));
        }
        return "void";
    }
    
    private String visitMainMethod(ASTNode node) {
        SymbolTable methodScope = new SymbolTable(symbolTable);
        
        // Adicionar parâmetros ao escopo
        if (node.children.size() > 1) {
            String paramName = (String) node.children.get(1);
            methodScope.addSymbol(paramName, "String[]", SymbolTable.SymbolKind.PARAMETER);
        }
        
        // Visitar corpo do método
        if (node.children.size() > 2 && node.children.get(2) instanceof ASTNode) {
            TypeChecker methodChecker = new TypeChecker();
            methodChecker.symbolTable = methodScope;
            methodChecker.visit((ASTNode) node.children.get(2));
            errors.addAll(methodChecker.errors);
        }
        
        return "void";
    }
    
    private String visitVarDeclaration(ASTNode node) {
        String type = ((ASTNode) node.children.get(0)).children.get(0).toString();
        String varName = node.children.get(1).toString();
        
        if (!symbolTable.addSymbol(varName, type, SymbolTable.SymbolKind.VARIABLE)) {
            errors.add("Variável já declarada: " + varName);
        }
        
        // Verificar inicialização
        if (node.children.size() > 2) {
            String exprType = visit((ASTNode) node.children.get(2));
            if (!isCompatible(type, exprType)) {
                errors.add(String.format("Tipo incompatível: não é possível converter %s para %s", 
                    exprType, type));
            }
        }
        
        return "void";
    }
    
    private String visitAssignment(ASTNode node) {
        String varName = node.children.get(0).toString();
        SymbolTable.Symbol symbol = symbolTable.getSymbol(varName);
        
        if (symbol == null) {
            errors.add("Variável não declarada: " + varName);
            return "error";
        }
        
        String exprType = visit((ASTNode) node.children.get(1));
        if (!isCompatible(symbol.type, exprType)) {
            errors.add(String.format("Atribuição inválida: %s = %s", symbol.type, exprType));
        }
        
        return symbol.type;
    }
    
    private String visitMethodCall(ASTNode node) {
        // Verificação simplificada para System.out.println
        if (node.children.size() >= 2 && 
            node.children.get(0).equals("System") && 
            node.children.get(1).equals("out") &&
            node.children.get(2).equals("println")) {
            return "void";
        }
        
        errors.add("Método não encontrado: " + node.children);
        return "error";
    }
    
    private String visitBinaryOp(ASTNode node) {
        String op = node.children.get(0).toString();
        String leftType = visit((ASTNode) node.children.get(1));
        String rightType = visit((ASTNode) node.children.get(2));
        
        if (!leftType.equals(rightType)) {
            errors.add(String.format("Tipos incompatíveis em operação %s: %s e %s", 
                op, leftType, rightType));
            return "error";
        }
        
        // Verificar operações válidas
        switch (op) {
            case "+": case "-": case "*": case "/":
                if (!leftType.equals("int") && !leftType.equals("float")) {
                    errors.add("Operação aritmética inválida para tipo: " + leftType);
                    return "error";
                }
                return leftType;
            case "==": case "!=": case "<": case ">": case "<=": case ">=":
                return "boolean";
            case "&&": case "||":
                if (!leftType.equals("boolean")) {
                    errors.add("Operação lógica inválida para tipo: " + leftType);
                    return "error";
                }
                return "boolean";
            default:
                return "error";
        }
    }
    
    private String visitIfStatement(ASTNode node) {
        String conditionType = visit((ASTNode) node.children.get(0));
        if (!conditionType.equals("boolean")) {
            errors.add("Condição do if deve ser booleana, encontrado: " + conditionType);
        }
        
        visit((ASTNode) node.children.get(1)); // then branch
        
        if (node.children.size() > 2) {
            visit((ASTNode) node.children.get(2)); // else branch
        }
        
        return "void";
    }
    
    private String visitWhileStatement(ASTNode node) {
        String conditionType = visit((ASTNode) node.children.get(0));
        if (!conditionType.equals("boolean")) {
            errors.add("Condição do while deve ser booleana, encontrado: " + conditionType);
        }
        
        visit((ASTNode) node.children.get(1)); // body
        
        return "void";
    }
    
    private String visitBlock(ASTNode node) {
        SymbolTable blockScope = new SymbolTable(symbolTable);
        TypeChecker blockChecker = new TypeChecker();
        blockChecker.symbolTable = blockScope;
        
        for (Object child : node.children) {
            if (child instanceof List) {
                for (Object stmt : (List<?>) child) {
                    if (stmt instanceof ASTNode) {
                        blockChecker.visit((ASTNode) stmt);
                    }
                }
            }
        }
        
        errors.addAll(blockChecker.errors);
        return "void";
    }
    
    private String visitIdentifier(ASTNode node) {
        String name = node.children.get(0).toString();
        SymbolTable.Symbol symbol = symbolTable.getSymbol(name);
        
        if (symbol == null) {
            errors.add("Identificador não declarado: " + name);
            return "error";
        }
        
        return symbol.type;
    }
    
    private boolean isCompatible(String targetType, String sourceType) {
        if (targetType.equals(sourceType)) return true;
        if (targetType.equals("float") && sourceType.equals("int")) return true;
        return false;
    }
}