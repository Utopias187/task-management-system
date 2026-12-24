CC = gcc
CFLAGS = -Wall -Wextra -Wpedantic -std=c11 -Iinclude
TARGET = task
SRC = src/main.c src/cli.c src/store.c src/task.c

all: $(TARGET)

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) $(SRC) -o $(TARGET)

clean:
ifeq ($(OS),Windows_NT)
	del /Q $(TARGET).exe 2>nul || exit 0
else
	rm -f $(TARGET)
endif

.PHONY: all clean
