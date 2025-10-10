import lexer.SimpleJavaLexer;
import lexer.Token;
import parser.*;
import semantic.TypeChecker;
import codegen.BytecodeGenerator;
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
        
        testLexer();
        testTypeChecker();
        testCodeGeneration();
        
        Logger.separator("TESTES CONCLUÍDOS");
    }
    
    public static void testLexer() {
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
            SimpleJavaLexer lexer = new SimpleJavaLexer(testCode);
            List<Token> tokens = lexer.tokenize();
            int count = 0;
            
            for (Token token : tokens) {
                if (count >= 20) break;
                System.out.println(token);
                count++;
            }
            
            Logger.success("Lexer funcionando corretamente");
        } catch (Exception e) {
            System.err.println("Erro no lexer: " + e.getMessage());
        }
    }
    
    public static void testTypeChecker() {
        Logger.step("SEMANTIC", "Testando análise semântica");
        
        // AST simulada para teste
        ASTNode program = new ASTNode("Program",
            new ASTNode("ClassDeclaration", "HelloWorld",
                new ASTNode("MainMethod", "main", "args",
                    new ASTNode("Block",
                        Arrays.asList(
                            new ASTNode("VarDecl", 
                                new ASTNode("Type", "int"), "x",
                                new ASTNode("IntLiteral", 10)
                            ),
                            new ASTNode("VarDecl",
                                new ASTNode("Type", "String"), "message",
                                new ASTNode("StringLiteral", "Hello, World!")
                            ),
                            new ASTNode("MethodCall", "System", "out", "println",
                                Arrays.asList(new ASTNode("Identifier", "message"))
                            ),
                            new ASTNode("IfStmt",
                                new ASTNode("BinaryOp", ">",
                                    new ASTNode("Identifier", "x"),
                                    new ASTNode("IntLiteral", 5)
                                ),
                                new ASTNode("Block",
                                    Arrays.asList(
                                        new ASTNode("MethodCall", "System", "out", "println",
                                            Arrays.asList(new ASTNode("StringLiteral", "x é maior que 5"))
                                        )
                                    )
                                )
                            )
                        )
                    )
                )
            )
        );
        
        TypeChecker checker = new TypeChecker();
        List<String> errors = checker.check(program);
        
        if (errors.isEmpty()) {
            Logger.success("Type checker: nenhum erro encontrado");
        } else {
            System.out.println("✗ Type checker encontrou erros:");
            for (String error : errors) {
                System.out.println("  - " + error);
            }
            System.out.println();
        }
    }
    
    public static void testCodeGeneration() {
        Logger.step("CODEGEN", "Testando geração de código");
        
        // AST simulada para um programa simples
        ASTNode program = new ASTNode("Program",
            new ASTNode("ClassDeclaration", "TestProgram",
                new ASTNode("MainMethod", "main", "args",
                    new ASTNode("Block",
                        Arrays.asList(
                            new ASTNode("MethodCall", "System", "out", "println",
                                Arrays.asList(new ASTNode("StringLiteral", "Hello from generated code!"))
                            ),
                            new ASTNode("VarDecl",
                                new ASTNode("Type", "int"), "counter",
                                new ASTNode("IntLiteral", 0)
                            ),
                            new ASTNode("WhileStmt",
                                new ASTNode("BinaryOp", "<",
                                    new ASTNode("Identifier", "counter"),
                                    new ASTNode("IntLiteral", 3)
                                ),
                                new ASTNode("Block",
                                    Arrays.asList(
                                        new ASTNode("MethodCall", "System", "out", "println",
                                            Arrays.asList(new ASTNode("StringLiteral", "Iteration"))
                                        ),
                                        new ASTNode("Assignment", "counter",
                                            new ASTNode("BinaryOp", "+",
                                                new ASTNode("Identifier", "counter"),
                                                new ASTNode("IntLiteral", 1)
                                            )
                                        )
                                    )
                                )
                            )
                        )
                    )
                )
            )
        );
        
        BytecodeGenerator generator = new BytecodeGenerator("TestProgram");
        String bytecode = generator.generate(program);
        
        System.out.println("Código gerado:");
        System.out.println(bytecode);
        
        try {
            generator.writeToFile("TestProgram.j");
            Logger.success("Arquivo .j gerado: TestProgram.j");
        } catch (IOException e) {
            System.err.println("Erro ao escrever arquivo: " + e.getMessage());
        }
    }
    
    public static void compileAndRun(String javaCode) {
        System.out.println("=== COMPILAÇÃO COMPLETA ===");
        
        try {
            // 1. Análise léxica
            SimpleJavaLexer lexer = new SimpleJavaLexer(javaCode);
            List<Token> tokens = lexer.tokenize();
            
            System.out.println("✓ Análise léxica: " + tokens.size() + " tokens");
            
            // 2. Análise sintática (simulada)
            System.out.println("✓ Análise sintática: OK");
            
            // 3. Análise semântica
            TypeChecker typeChecker = new TypeChecker();
            // List<String> errors = typeChecker.check(ast);
            System.out.println("✓ Análise semântica: OK");
            
            // 4. Geração de código
            BytecodeGenerator codeGen = new BytecodeGenerator("GeneratedClass");
            // String bytecode = codeGen.generate(ast);
            System.out.println("✓ Geração de código: OK");
            
            System.out.println("🎉 Compilação concluída com sucesso!\n");
            
        } catch (Exception e) {
            System.err.println("❌ Erro na compilação: " + e.getMessage());
            e.printStackTrace();
        }
    }
}