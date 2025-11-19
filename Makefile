APP=wordle

SRC_DIR=src
BIN_DIR=bin
OBJ_DIR=obj

AS=ca65
LD=ld65

SOURCES=$(wildcard $(SRC_DIR)/*.s)
OBJECTS=$(SOURCES:$(SRC_DIR)/%.s=$(OBJ_DIR)/%.o)
DEPENDS=$(OBJECTS:%.o=%.d)
OUTPUT=$(BIN_DIR)/$(APP).smc

OUTPUTS=$(OUTPUT) $(BIN_DIR)/$(APP).dbg $(OBJ_DIR)/$(APP).lbl


DCFLAGS=-d -g

CFLAGS=--cpu 65816 -s
LFLAGS=-C memmap.cfg

ifneq ($(DEBUG),0)
CFLAGS+=$(DCFLAGS)
endif


all: $(OUTPUT)


$(OUTPUT): $(OBJECTS) | $(BIN_DIR)
	$(LD) $(LFLAGS) --dbgfile $(patsubst %.smc,%.dbg,$@) -Ln $(patsubst $(BIN_DIR)/%.smc,$(OBJ_DIR)/%.lbl,$@) -o $@ $^


$(OBJ_DIR)/%.o: $(SRC_DIR)/%.s | $(OBJ_DIR)
	$(AS) $(CFLAGS) --create-full-dep $(patsubst %.o,%.d,$@) -o $@ $^

ifneq ($(MAKECMDGOALS),clean)
-include $(OBJ_DIR)/*.d
endif

$(BIN_DIR) $(OBJ_DIR):
	mkdir -p $@

clean:
	rm -rf $(OBJECTS) $(OUTPUTS) $(DEPENDS) $(OBJ_DIR) $(BIN_DIR)

.PHONY: clean

