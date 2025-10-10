package codegen;

import java.util.*;

public class JVMInstructions {
    public static final Map<String, String> TYPE_DESCRIPTORS = Map.of(
        "int", "I",
        "boolean", "Z",
        "String", "Ljava/lang/String;",
        "void", "V"
    );
    
    public static final Map<String, String> LOAD_INSTRUCTIONS = Map.of(
        "int", "iload",
        "boolean", "iload",
        "String", "aload"
    );
    
    public static final Map<String, String> STORE_INSTRUCTIONS = Map.of(
        "int", "istore",
        "boolean", "istore", 
        "String", "astore"
    );
    
    public static String getMethodDescriptor(String returnType, List<String> paramTypes) {
        StringBuilder descriptor = new StringBuilder("(");
        for (String paramType : paramTypes) {
            descriptor.append(TYPE_DESCRIPTORS.getOrDefault(paramType, "Ljava/lang/Object;"));
        }
        descriptor.append(")").append(TYPE_DESCRIPTORS.getOrDefault(returnType, "V"));
        return descriptor.toString();
    }
    
    public static String getFieldDescriptor(String type) {
        return TYPE_DESCRIPTORS.getOrDefault(type, "Ljava/lang/Object;");
    }
}