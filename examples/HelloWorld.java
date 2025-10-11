public class HelloWorld {
    public static void main(String[] args) {
        int x = 10;
        String message = "Hello, World!";
        
        System.out.println(message);
        
        if (x > 5) {
            System.out.println("x é maior que 5");
        }
        
        int counter = 0;
        while (counter < 3) {
            System.out.println("Counter: " + counter);
            counter = counter + 1;
        }
    }
}
