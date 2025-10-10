package parser;

import java.util.ArrayList;
import java.util.List;

public class ASTNode {
    public final String type;
    public final List<Object> children;
    public final int line;
    public final int column;
    
    public ASTNode(String type, Object... children) {
        this.type = type;
        this.children = new ArrayList<>();
        for (Object child : children) {
            this.children.add(child);
        }
        this.line = -1;
        this.column = -1;
    }
    
    public ASTNode(String type, int line, int column, Object... children) {
        this.type = type;
        this.children = new ArrayList<>();
        for (Object child : children) {
            this.children.add(child);
        }
        this.line = line;
        this.column = column;
    }
    
    public void addChild(Object child) {
        children.add(child);
    }
    
    public Object getChild(int index) {
        return children.get(index);
    }
    
    public int getChildCount() {
        return children.size();
    }
    
    @Override
    public String toString() {
        return toString(0);
    }
    
    private String toString(int indent) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < indent; i++) {
            sb.append("  ");
        }
        sb.append(type);
        
        if (!children.isEmpty()) {
            sb.append(" [\n");
            for (Object child : children) {
                if (child instanceof ASTNode) {
                    sb.append(((ASTNode) child).toString(indent + 1));
                } else {
                    for (int i = 0; i <= indent; i++) {
                        sb.append("  ");
                    }
                    sb.append(child.toString());
                }
                sb.append("\n");
            }
            for (int i = 0; i < indent; i++) {
                sb.append("  ");
            }
            sb.append("]");
        }
        
        return sb.toString();
    }
}