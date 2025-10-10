package semantic;

import java.util.*;

public class SymbolTable {
    private final Map<String, Symbol> symbols = new HashMap<>();
    private final SymbolTable parent;
    private final int level;
    
    public SymbolTable() {
        this.parent = null;
        this.level = 0;
    }
    
    public SymbolTable(SymbolTable parent) {
        this.parent = parent;
        this.level = parent.level + 1;
    }
    
    public boolean addSymbol(String name, String type, SymbolKind kind) {
        if (symbols.containsKey(name)) {
            return false;
        }
        symbols.put(name, new Symbol(name, type, kind, level));
        return true;
    }
    
    public Symbol getSymbol(String name) {
        Symbol symbol = symbols.get(name);
        if (symbol != null) {
            return symbol;
        }
        if (parent != null) {
            return parent.getSymbol(name);
        }
        return null;
    }
    
    public boolean symbolExists(String name) {
        return getSymbol(name) != null;
    }
    
    public SymbolTable getParent() {
        return parent;
    }
    
    public int getLevel() {
        return level;
    }
    
    public enum SymbolKind {
        VARIABLE, METHOD, CLASS, PARAMETER
    }
    
    public static class Symbol {
        public final String name;
        public final String type;
        public final SymbolKind kind;
        public final int scopeLevel;
        
        public Symbol(String name, String type, SymbolKind kind, int scopeLevel) {
            this.name = name;
            this.type = type;
            this.kind = kind;
            this.scopeLevel = scopeLevel;
        }
        
        @Override
        public String toString() {
            return String.format("Symbol{%s, %s, %s, level=%d}", 
                name, type, kind, scopeLevel);
        }
    }
}