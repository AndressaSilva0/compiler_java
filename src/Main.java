import lexer.SimpleJavaLexer;
import lexer.Token;
import parser.Parser;
import parser.ASTNode;
import semantic.TypeChecker;
import codegen.BytecodeGenerator;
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
        
        Logger.separator("COMPILADOR JAVA - INICIANDO COMPILAÇÃO");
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
            
            // 3. Análise sintática
            Logger.step("PARSER", "Construindo AST...");
            Parser parser = new Parser(tokens);
            ASTNode ast = parser.getAST();
            Logger.success("✓ AST construída com sucesso");
            
            // 4. Análise semântica
            Logger.step("SEMANTIC", "Verificando tipos...");
            TypeChecker typeChecker = new TypeChecker();
            List<String> errors = typeChecker.check(ast);
            
            if (!errors.isEmpty()) {
                Logger.error("Erros encontrados:");
                for (String error : errors) {
                    System.out.println("  • " + error);
                }
                return;
            }
            Logger.success("✓ Verificação semântica concluída");
            
            // 5. Geração de código
            Logger.step("CODEGEN", "Gerando bytecode...");
            String className = extractClassName(sourceCode);
            BytecodeGenerator generator = new BytecodeGenerator(className);
            String bytecode = generator.generate(ast);
            
            String outputFile = className + ".j";
            generator.writeToFile(outputFile);
            Logger.success("✓ Bytecode gerado: " + outputFile);
            
            Logger.separator("COMPILAÇÃO CONCLUÍDA COM SUCESSO 🎉");
            System.out.println("📊 Estatísticas:");
            System.out.println("   • Tokens: " + tokens.size());
            System.out.println("   • Linhas de bytecode: " + bytecode.split("\n").length);
            System.out.println("   • Arquivo gerado: " + outputFile);
            
        } catch (Exception e) {
            Logger.error("Erro durante a compilação: " + e.getMessage());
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
    
    private static String extractClassName(String sourceCode) {
        // Extrai o nome da classe do código fonte
        String[] lines = sourceCode.split("\n");
        for (String line : lines) {
            if (line.contains("class") && line.contains("{")) {
                String[] parts = line.split("\\s+");
                for (int i = 0; i < parts.length; i++) {
                    if (parts[i].equals("class") && i + 1 < parts.length) {
                        return parts[i + 1].replace("{", "").trim();
                    }
                }
            }
        }
        return "Output";
    }
}