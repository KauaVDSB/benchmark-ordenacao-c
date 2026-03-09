# O compilador que usaremos
CC = gcc

# Flags de compilação: 
# -Wall e -Wextra: Ativam todos os avisos (nosso radar contra bugs e vazamentos).
# -g: Embutir símbolos de debug (crucial para usarmos o GDB e rastrearmos ponteiros depois).
# -I./include: Diz ao compilador onde procurar os arquivos .h.
CFLAGS = -Wall -Wextra -g -I./include

# Diretórios que criamos no setup
SRC_DIR = src
OBJ_DIR = obj
BIN_DIR = bin

# Mapeia todos os arquivos .c dentro de src/
SOURCES = $(wildcard $(SRC_DIR)/*.c)

# Define que para cada .c haverá um .o (arquivo objeto, código de máquina não linkado) na pasta obj/
OBJECTS = $(patsubst $(SRC_DIR)/%.c, $(OBJ_DIR)/%.o, $(SOURCES))

# O nome do nosso executável final
EXECUTABLE = $(BIN_DIR)/benchmark

# Regra 'default' quando você digita apenas 'make' no terminal
all: $(EXECUTABLE)

# Passo de Linkagem: Junta todos os .o em um único executável
$(EXECUTABLE): $(OBJECTS)
	$(CC) $(CFLAGS) -o $@ $^

# Passo de Compilação: Traduz cada .c para .o isoladamente
$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	$(CC) $(CFLAGS) -c $< -o $@

# Regra de limpeza: 'make clean' apaga os binários para uma compilação limpa
clean:
	rm -f $(OBJ_DIR)/*.o $(EXECUTABLE)