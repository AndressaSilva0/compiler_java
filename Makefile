all: lexer

lexer: lexer.l test.c tokens.h
	flex -o lexer.c lexer.l
	gcc -o lexer lexer.c test.c -lfl

clean:
	rm -f lexer lexer.c
