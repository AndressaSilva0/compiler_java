import lexer.SimpleJavaLexer;
import lexer.Token;
import parser.SimpleJavaParser;
import parser.ASTNode;
import util.Logger;
import java.io.*;
import java.util.*;

public class Main {
    public static void main(String[] args) {
        if (args.length < 1) {
            System.out.println("Uso: java Main <arquivo.java> [--verbose]");
            System.out.println("Exemplo: java Main HelloWorld.java --verbose");
            return;
        }
        
        String filename = args[0];
        boolean verbose = args.length > 1 && args[1].equals("--verbose");
        
        Logger.setVerbose(verbose);
        if (verbose) {
            Logger.setLevel(Logger.Level.DEBUG);
        }
        
        Logger.separator("COMPILADOR JAVA - ANÁLISE LÉXICA E SINTÁTICA");
        System.out.println("🔍 Arquivo: " + filename);
        
        try {
            // 1. Ler arquivo
            String sourceCode = readFile(filename);
            Logger.info("Fase 1: Leitura do arquivo concluída");
            
            // 2. Análise léxica
            Logger.step("LEXER", "Analisando tokens...");
            SimpleJavaLexer lexer = new SimpleJavaLexer(sourceCode);
            List<Token> tokens = lexer.tokenize();
            Logger.success("✓ " + tokens.size() + " tokens encontrados");
            
            if (verbose) {
                Logger.info("📋 Tokens encontrados:");
                for (int i = 0; i < Math.min(tokens.size(), 20); i++) {
                    System.out.println("   " + tokens.get(i));
                }
                if (tokens.size() > 20) {
                    System.out.println("   ... e mais " + (tokens.size() - 20) + " tokens");
                }
            }
            
            // 3. Análise sintática
            Logger.step("PARSER", "Construindo AST...");
            SimpleJavaParser parser = new SimpleJavaParser(tokens);
            ASTNode ast = parser.parse();
            Logger.success("✓ AST construída com sucesso");
            
            // Exibir informações da AST
            if (verbose) {
                Logger.info("📊 Estrutura da AST:");
                printAST(ast, 0);
            }
            
            Logger.separator("ANÁLISE CONCLUÍDA COM SUCESSO 🎉");
            System.out.println("📊 Estatísticas:");
            System.out.println("   • Análise léxica: ✓ " + tokens.size() + " tokens");
            System.out.println("   • Análise sintática: ✓ Concluída");
            System.out.println("   • AST gerada: ✓ " + countNodes(ast) + " nós");
            
        } catch (Exception e) {
            Logger.error("Erro durante a análise: " + e.getMessage());
            if (verbose) {
                e.printStackTrace();
            }
        }
    }
    
    private static String readFile(String filename) throws IOException {
        StringBuilder content = new StringBuilder();
        try (BufferedReader reader = new BufferedReader(new FileReader(filename))) {
            String line;
            while ((line = reader.readLine()) != null) {
                content.append(line).append("\n");
            }
        }
        return content.toString();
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