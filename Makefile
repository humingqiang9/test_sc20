# Makefile for compilation and cleanup

CC = gcc
CFLAGS = -Wall -g
TARGET = program
SOURCES = $(wildcard *.c)
OBJECTS = $(SOURCES:.c=.o)

# Default target
all: $(TARGET)

# Compile the program
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# Compile object files
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Clean object files and executable
clean:
	rm -f $(OBJECTS) $(TARGET)

# Clean all including dependency files
clean-all: clean
	rm -f *.d

# Install the program (if needed)
install: $(TARGET)
	cp $(TARGET) /usr/local/bin/

.PHONY: all clean clean-all install