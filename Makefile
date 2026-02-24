CC = gcc
CFLAGS = -Wall -Wextra -Werror -pedantic -std=c11 -Iinclude
LDFLAGS =

SRC_DIR = src
INC_DIR = include
BUILD_DIR = build
TEST_DIR = tests

SRCS = $(wildcard $(SRC_DIR)/*.c)
OBJS = $(SRCS:$(SRC_DIR)/%.c=$(BUILD_DIR)/%.o)

TARGET = sysmon

# Debug build
DEBUG_CFLAGS = $(CFLAGS) -g -O0 -DDEBUG

# Release build
RELEASE_CFLAGS = $(CFLAGS) -O2 -DNDEBUG

.PHONY: all clean debug release test

all: release

release: CFLAGS := $(RELEASE_CFLAGS)
release: $(TARGET)

debug: CFLAGS := $(DEBUG_CFLAGS)
debug: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(OBJS) -o $@ $(LDFLAGS)

$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c | $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

test:
	$(CC) $(DEBUG_CFLAGS) $(TEST_DIR)/*.c $(filter-out $(BUILD_DIR)/main.o,$(OBJS)) -o $(BUILD_DIR)/test_runner $(LDFLAGS)
	./$(BUILD_DIR)/test_runner

clean:
	rm -rf $(BUILD_DIR)/*.o $(TARGET) $(BUILD_DIR)/test_runner
