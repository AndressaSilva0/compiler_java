JAVAC = javac
JAVA = java
SRC_DIR = src
TEST_DIR = test
BIN_DIR = bin

# Encontrar arquivos .java
SOURCES = $(wildcard $(SRC_DIR)/*/*.java)
TEST_SOURCES = $(wildcard $(TEST_DIR)/*.java)

.PHONY: all compile test clean

all: compile test

compile:
	@echo "🔨 Compilando projeto..."
	@mkdir -p $(BIN_DIR)
	$(JAVAC) -d $(BIN_DIR) $(SOURCES) $(TEST_SOURCES)

test: compile
	@echo "🚀 Executando testes..."
	$(JAVA) -cp $(BIN_DIR) TestPrograms

clean:
	@echo "🧹 Limpando arquivos compilados..."
	rm -rf $(BIN_DIR)

help:
	@echo "Comandos: make, make test, make clean"