# 🖥️ Analisador Léxico - Projeto de Compilador

![Status](https://img.shields.io/badge/status-em%20desenvolvimento-yellow)  
![Linguagem](https://img.shields.io/badge/language-C%2FFlex-blue)  
![Última atualização](https://img.shields.io/badge/última%20atualização-2025--09--12-green)

## Sumário
1. [Descrição do Projeto](#descrição-do-projeto)  
2. [Funcionalidades](#funcionalidades)  
3. [Pré-requisitos](#pré-requisitos)  
4. [Instalação](#instalação)  
   - [Linux](#linux)  
   - [Windows](#windows)  
   - [macOS](#macos)  
5. [Como Usar](#como-usar)  
6. [Exemplos de Uso](#exemplos-de-uso)  
7. [Contribuição](#contribuição)  
8. [Licença](#licença)  

---

## Descrição do Projeto
O **Analisador Léxico** é um projeto educacional que demonstra o funcionamento da **primeira etapa de um compilador**: o processamento léxico.  
Ele identifica tokens, palavras-chave, identificadores, números e símbolos em arquivos de código-fonte escritos em C.  

> O projeto é modular e extensível, permitindo futuras implementações de análise sintática e semântica.

---

## Funcionalidades
- Identificação de tokens:
  - Palavras-chave (`int`, `return`, etc.)
  - Identificadores
  - Números inteiros e reais
  - Operadores e símbolos (`+`, `-`, `*`, `/`, `;`, `{`, `}` etc.)
- Saída em console ou arquivo `.txt`
- Estrutura preparada para expansão em compilador completo

---

## Pré-requisitos
- **Flex** (gerador de analisador léxico)  
- **GCC** (compilador C)  
- Terminal / Prompt de comando  

> Para Windows, recomenda-se usar **Cygwin**, **MinGW** ou **WSL**.

---

## Instalação

### Linux
```bash
sudo apt update
sudo apt install flex gcc build-essential -y
git clone <URL_DO_REPOSITORIO>
cd <PASTA_DO_PROJETO>
flex lexer.l
gcc -o analisador-lex lex.yy.c test.c -lfl
```

### Windows
1. Instale Cygwin/MinGW com Flex e GCC.  
2. Abra o terminal e navegue até a pasta do projeto:  
```bash
cd <PASTA_DO_PROJETO>
flex lexer.l
gcc -o analisador-lex lex.yy.c test.c -lfl
```

### macOS
```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew install flex gcc
git clone <URL_DO_REPOSITORIO>
cd <PASTA_DO_PROJETO>
flex lexer.l
gcc -o analisador-lex lex.yy.c test.c -lfl
```

---

## Como Usar
1. Execute o analisador:
```bash
./analisador-lex
```
2. Saída no console com tokens reconhecidos.  
3. Para salvar em arquivo:
```bash
./analisador-lex > saida.txt
```

---

## Exemplos de Uso
Arquivo `test.c`:
```c
int main() {
    int x = 10;
    return x;
}
```

Saída esperada:
```
TOKEN: int
TOKEN: main
TOKEN: (
TOKEN: )
TOKEN: {
TOKEN: int
TOKEN: x
TOKEN: =
TOKEN: 10
TOKEN: ;
TOKEN: return
TOKEN: x
TOKEN: ;
TOKEN: }
```

---

## Contribuição
Contribuições são bem-vindas!  
1. Fork do projeto  
2. Criação de branch (`feature/nova-funcionalidade` ou `bugfix/correção`)  
3. Pull request com descrição detalhada  
4. Revisão e merge

---

## Licença
Este projeto é licenciado sob a [MIT License](LICENSE).

