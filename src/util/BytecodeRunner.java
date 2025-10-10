package util;

import java.io.*;

public class BytecodeRunner {
    
    public static void compileAndRunJasmin(String jasminFile) {
        try {
            String className = jasminFile.replace(".j", "");
            
            Logger.info("Compilando bytecode com Jasmin...");
            ProcessBuilder pb = new ProcessBuilder("java", "-jar", "jasmin.jar", jasminFile);
            Process process = pb.start();
            int result = process.waitFor();
            
            if (result == 0) {
                Logger.success("Bytecode compilado com sucesso");
                
                Logger.info("Executando classe...");
                ProcessBuilder runPb = new ProcessBuilder("java", className);
                runPb.redirectErrorStream(true);
                Process runProcess = runPb.start();
                
                // Capturar saída
                BufferedReader reader = new BufferedReader(new InputStreamReader(runProcess.getInputStream()));
                String line;
                while ((line = reader.readLine()) != null) {
                    System.out.println(line);
                }
                
                runProcess.waitFor();
                Logger.success("Execução concluída");
                
            } else {
                Logger.error("Erro ao compilar bytecode");
            }
            
        } catch (Exception e) {
            Logger.error("Erro ao executar bytecode: " + e.getMessage());
        }
    }
    
    public static void showBytecodeHelp() {
        System.out.println("\n📋 COMO EXECUTAR O BYTECODE GERADO:");
        System.out.println("1. Instale o Jasmin: http://jasmin.sourceforge.net/");
        System.out.println("2. Baixe jasmin.jar e coloque na pasta do projeto");
        System.out.println("3. Execute: java -jar jasmin.jar SeuArquivo.j");
        System.out.println("4. Execute: java SuaClasse");
        System.out.println("\n💡 Alternativa: Use o comando integrado:");
        System.out.println("   java Main seu_arquivo.java --verbose");
    }
}
