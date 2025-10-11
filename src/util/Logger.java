package util;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class Logger {
    public enum Level {
        DEBUG, INFO, WARN, ERROR, SUCCESS
    }
    
    private static Level currentLevel = Level.INFO;
    private static boolean verbose = false;
    
    public static void setLevel(Level level) {
        currentLevel = level;
    }
    
    public static void setVerbose(boolean verbose) {
        Logger.verbose = verbose;
    }
    
    public static boolean getVerbose() {
        return verbose;
    }
    
    public static void debug(String message) {
        if (verbose && currentLevel.ordinal() <= Level.DEBUG.ordinal()) {
            log(Level.DEBUG, message);
        }
    }
    
    public static void info(String message) {
        if (currentLevel.ordinal() <= Level.INFO.ordinal()) {
            log(Level.INFO, message);
        }
    }
    
    public static void warn(String message) {
        if (currentLevel.ordinal() <= Level.WARN.ordinal()) {
            log(Level.WARN, message);
        }
    }
    
    public static void error(String message) {
        if (currentLevel.ordinal() <= Level.ERROR.ordinal()) {
            log(Level.ERROR, message);
        }
    }
    
    public static void success(String message) {
        if (currentLevel.ordinal() <= Level.SUCCESS.ordinal()) {
            log(Level.SUCCESS, message);
        }
    }
    
    private static void log(Level level, String message) {
        String timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("HH:mm:ss.SSS"));
        String levelStr = getLevelString(level);
        System.out.printf("[%s] %s %s%n", timestamp, levelStr, message);
    }
    
    private static String getLevelString(Level level) {
        switch (level) {
            case DEBUG: return "🔍 DEBUG";
            case INFO: return "ℹ️  INFO ";
            case WARN: return "⚠️  WARN ";
            case ERROR: return "❌ ERROR";
            case SUCCESS: return "✅ SUCCESS";
            default: return "📝 LOG  ";
        }
    }
    
    public static void separator(String title) {
        System.out.println("\n" + "=".repeat(60));
        System.out.println("  " + title);
        System.out.println("=".repeat(60));
    }
    
    public static void step(String step, String description) {
        System.out.printf("📋 [%s] %s%n", step, description);
    }
}
