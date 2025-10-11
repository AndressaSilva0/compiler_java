import lexer.SimpleJavaLexer;
import lexer.Token;
import parser.SimpleJavaParser;
import parser.ASTNode;
import util.Logger;
import java.io.*;
import java.util.*;

public class TestPrograms {
    
    public static void main(String[] args) {
        // Configurar logging baseado nos argumentos
        boolean verbose = args.length > 0 && args[0].equals("--verbose");
        Logger.setVerbose(verbose);
        
        if (verbose) {
            Logger.setLevel(Logger.Level.DEBUG);
            Logger.info("Modo verbose ativado - logs detalhados habilitados");
        }
        
        Logger.separator("TESTES DO COMPILADOR JAVA");
        
        testLexerAndParser();
        
        Logger.separator("TESTES CONCLUÍDOS");
    }
    
    public static void testLexerAndParser() {
        Logger.step("LEXER", "Testando análise léxica");
        
        String testCode = """
            public class HelloWorld {
                public static void main(String[] args) {
                    int x = 10;
                    String message = "Hello, World!";
                    System.out.println(message);
                    if (x > 5) {
                        System.out.println("x é maior que 5");
                    }
                }
            }
            """;
            
        try {
            // Teste do lexer
            SimpleJavaLexer lexer = new SimpleJavaLexer(testCode);
            List<Token> tokens = lexer.tokenize();
            Logger.success("✓ Lexer executado com sucesso: " + tokens.size() + " tokens");
            
            // Teste do parser
            Logger.step("PARSER", "Testando análise sintática");
            SimpleJavaParser parser = new SimpleJavaParser(tokens);
            ASTNode ast = parser.parse();
            
            Logger.success("✓ Parser executado com sucesso");
            Logger.success("✓ AST construída: " + countNodes(ast) + " nós");
            
            if (Logger.getVerbose()) {
                Logger.info("📊 Estrutura da AST:");
                printAST(ast, 0);
            }
            
        } catch (Exception e) {
            Logger.error("✗ Erro no teste: " + e.getMessage());
            if (Logger.getVerbose()) {
                e.printStackTrace();
            }
        }
    }
    
    private static void printAST(ASTNode node, int depth) {
        if (node == null) return;
        
        StringBuilder indent = new StringBuilder();
        for (int i = 0; i < depth; i++) {
            indent.append("  ");
        }
        
        System.out.println(indent + "├─ " + node.getType() + ": " + node.getValue());
        
        for (ASTNode child : node.getChildren()) {
            printAST(child, depth + 1);
        }
    }
    
    private static int countNodes(ASTNode node) {
        if (node == null) return 0;
        
        int count = 1;
        for (ASTNode child : node.getChildren()) {
            count += countNodes(child);
        }
        return count;
    }
}