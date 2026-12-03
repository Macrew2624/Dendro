CC          = gcc
CFLAGS      = -Wall -Wextra -Werror -g
TARGET      = dendro
DEBUGTARGET = dendro_debug
SRC         = src/main.c

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) $(SRC) -o $@

$(DEBUGTARGET): $(SRC)
	$(CC) $(CFLAGS) $(SRC) -o $@

$(DEBUGTARGET): CFLAGS += -fsanitize=address,undefined

debug: $(DEBUGTARGET)

clean:
	rm -f $(TARGET) $(DEBUGTARGET)

test: $(TARGET)
	sh tests/run.sh

.PHONY: debug clean test