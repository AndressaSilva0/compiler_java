package codegen;

import parser.ASTNode;
import java.io.*;
import java.util.*;
import util.Logger;

public class BytecodeGenerator {
    private final String className;
    private final StringBuilder code;
    private int labelCounter;
    
    public BytecodeGenerator(String className) {
        this.className = className;
        this.code = new StringBuilder();
        this.labelCounter = 0;
    }
    
    public String generate(ASTNode node) {
        Logger.debug("Iniciando geração de código para classe: " + className);
        code.setLength(0);
        
        generateClassHeader();
        Logger.debug("Cabeçalho da classe gerado");
        
        generateMainMethod(node);
        Logger.debug("Método main gerado");
        
        generateClassFooter();
        Logger.debug("Rodapé da classe gerado");
        
        String result = code.toString();
        Logger.success("Geração de código concluída: " + result.split("\n").length + " linhas geradas");
        
        return result;
    }
    
    private void generateClassHeader() {
        code.append(".class public ").append(className).append("\n");
        code.append(".super java/lang/Object\n\n");
        
        // Construtor padrão
        code.append(".method public <init>()V\n");
        code.append("  aload_0\n");
        code.append("  invokespecial java/lang/Object/<init>()V\n");
        code.append("  return\n");
        code.append(".end method\n\n");
    }
    
    private void generateMainMethod(ASTNode node) {
        code.append(".method public static main([Ljava/lang/String;)V\n");
        code.append("  .limit stack 100\n");
        code.append("  .limit locals 100\n\n");
        
        visit(node);
        
        code.append("  return\n");
        code.append(".end method\n");
    }
    
    private void generateClassFooter() {
        // Métodos utilitários podem ser adicionados aqui
    }
    
    private void visit(ASTNode node) {
        if (node == null) return;
        
        switch (node.type) {
            case "Program":
                visitProgram(node);
                break;
            case "ClassDeclaration":
                visitClassDeclaration(node);
                break;
            case "MainMethod":
                visitMainMethodNode(node);
                break;
            case "Block":
                visitBlock(node);
                break;
            case "VarDecl":
                visitVarDeclaration(node);
                break;
            case "Assignment":
                visitAssignment(node);
                break;
            case "MethodCall":
                visitMethodCall(node);
                break;
            case "BinaryOp":
                visitBinaryOp(node);
                break;
            case "IfStmt":
                visitIfStatement(node);
                break;
            case "WhileStmt":
                visitWhileStatement(node);
                break;
            case "IntLiteral":
                visitIntLiteral(node);
                break;
            case "StringLiteral":
                visitStringLiteral(node);
                break;
            case "BooleanLiteral":
                visitBooleanLiteral(node);
                break;
            case "Identifier":
                visitIdentifier(node);
                break;
            default:
                System.err.println("Node não suportado: " + node.type);
        }
    }
    
    private void visitProgram(ASTNode node) {
        for (Object child : node.children) {
            if (child instanceof ASTNode) {
                visit((ASTNode) child);
            }
        }
    }
    
    private void visitClassDeclaration(ASTNode node) {
        if (node.children.size() > 1 && node.children.get(1) instanceof ASTNode) {
            visit((ASTNode) node.children.get(1));
        }
    }
    
    private void visitMainMethodNode(ASTNode node) {
        if (node.children.size() > 2 && node.children.get(2) instanceof ASTNode) {
            visit((ASTNode) node.children.get(2));
        }
    }
    
    private void visitBlock(ASTNode node) {
        for (Object child : node.children) {
            if (child instanceof List) {
                for (Object stmt : (List<?>) child) {
                    if (stmt instanceof ASTNode) {
                        visit((ASTNode) stmt);
                    }
                }
            } else if (child instanceof ASTNode) {
                visit((ASTNode) child);
            }
        }
    }
    
    private void visitVarDeclaration(ASTNode node) {
        // Variáveis locais são alocadas automaticamente
        if (node.children.size() > 2) {
            visit((ASTNode) node.children.get(2)); // expressão de inicialização
            // A store seria feita aqui, mas simplificamos
        }
    }
    
    private void visitAssignment(ASTNode node) {
        visit((ASTNode) node.children.get(1)); // valor
        // Aqui viria a store para a variável
    }
    
    private void visitMethodCall(ASTNode node) {
        // System.out.println simplificado
        if (node.children.size() >= 3 && 
            node.children.get(0).equals("System") && 
            node.children.get(1).equals("out") &&
            node.children.get(2).equals("println")) {
            
            // Argumentos
            if (node.children.size() > 3) {
                List<?> args = (List<?>) node.children.get(3);
                for (Object arg : args) {
                    if (arg instanceof ASTNode) {
                        visit((ASTNode) arg);
                    }
                }
            }
            
            code.append("  getstatic java/lang/System/out Ljava/io/PrintStream;\n");
            code.append("  swap\n");
            code.append("  invokevirtual java/io/PrintStream/println(Ljava/lang/Object;)V\n");
        }
    }
    
    private void visitBinaryOp(ASTNode node) {
        String op = node.children.get(0).toString();
        visit((ASTNode) node.children.get(1));
        visit((ASTNode) node.children.get(2));
        
        switch (op) {
            case "+":
                code.append("  iadd\n");
                break;
            case "-":
                code.append("  isub\n");
                break;
            case "*":
                code.append("  imul\n");
                break;
            case "/":
                code.append("  idiv\n");
                break;
            case "==":
                code.append("  if_icmpeq L").append(labelCounter).append("\n");
                code.append("  iconst_0\n");
                code.append("  goto L").append(labelCounter + 1).append("\n");
                code.append("L").append(labelCounter).append(":\n");
                code.append("  iconst_1\n");
                code.append("L").append(labelCounter + 1).append(":\n");
                labelCounter += 2;
                break;
            case "&&":
                code.append("  iand\n");
                break;
            case "||":
                code.append("  ior\n");
                break;
        }
    }
    
    private void visitIfStatement(ASTNode node) {
        visit((ASTNode) node.children.get(0)); // condição
        int elseLabel = labelCounter++;
        int endLabel = labelCounter++;
        
        code.append("  ifeq L").append(elseLabel).append("\n");
        visit((ASTNode) node.children.get(1)); // then
        
        if (node.children.size() > 2) {
            code.append("  goto L").append(endLabel).append("\n");
            code.append("L").append(elseLabel).append(":\n");
            visit((ASTNode) node.children.get(2)); // else
            code.append("L").append(endLabel).append(":\n");
        } else {
            code.append("L").append(elseLabel).append(":\n");
        }
    }
    
    private void visitWhileStatement(ASTNode node) {
        int startLabel = labelCounter++;
        int endLabel = labelCounter++;
        
        code.append("L").append(startLabel).append(":\n");
        visit((ASTNode) node.children.get(0)); // condição
        code.append("  ifeq L").append(endLabel).append("\n");
        visit((ASTNode) node.children.get(1)); // body
        code.append("  goto L").append(startLabel).append("\n");
        code.append("L").append(endLabel).append(":\n");
    }
    
    private void visitIntLiteral(ASTNode node) {
        int value = (Integer) node.children.get(0);
        if (value >= 0 && value <= 5) {
            code.append("  iconst_").append(value).append("\n");
        } else if (value >= -128 && value <= 127) {
            code.append("  bipush ").append(value).append("\n");
        } else {
            code.append("  ldc ").append(value).append("\n");
        }
    }
    
    private void visitStringLiteral(ASTNode node) {
        String value = node.children.get(0).toString();
        code.append("  ldc \"").append(escapeString(value)).append("\"\n");
    }
    
    private void visitBooleanLiteral(ASTNode node) {
        boolean value = (Boolean) node.children.get(0);
        code.append("  iconst_").append(value ? "1" : "0").append("\n");
    }
    
    private void visitIdentifier(ASTNode node) {
        // Load da variável - simplificado
        String varName = node.children.get(0).toString();
        // Em uma implementação real, precisaríamos do índice da variável local
        code.append("  ; load ").append(varName).append("\n");
    }
    
    private String escapeString(String str) {
        return str.replace("\\", "\\\\")
                 .replace("\"", "\\\"")
                 .replace("\n", "\\n")
                 .replace("\t", "\\t");
    }
    
    public void writeToFile(String filename) throws IOException {
        try (PrintWriter out = new PrintWriter(filename)) {
            out.print(code.toString());
        }
    }
}