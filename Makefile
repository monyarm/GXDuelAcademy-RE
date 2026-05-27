SHELL:=/bin/bash -O globstar
# Tools
AS := arm-none-eabi-as
CC := arm-none-eabi-gcc  # For preprocessing
LD := arm-none-eabi-ld
OBJCOPY := arm-none-eabi-objcopy
FORMAT_CARDS := tools/format_cards.py
FORMAT_SHOP  := tools/format_shop.py
PNGTOBIN := tools/pngtobin.nim

# Files
ORIG_ROM := original.gba
DISASM_ASM := tmp/rom.s
ROM_ASM := src/asm/main.s
OUT_ROM := rebuilt.gba
LINKER_SCRIPT := src/linker.ld

SRC_DIR := src
ASM_DIR := $(SRC_DIR)/asm
BIN_DIR := $(SRC_DIR)/bin
DATA_DIR := $(SRC_DIR)/data
PNG_DIR := $(SRC_DIR)/png

ASM_FILES := $(wildcard $(ASM_DIR)/*.s)
ASM_FILES += $(wildcard $(ASM_DIR)/*.S)
ASM_FILES += $(wildcard $(ASM_DIR)/*.inc)
BIN_FILES := $(wildcard $(BIN_DIR)/*.bin)
PNG_FILES := $(wildcard $(PNG_DIR)/**/*.png)
PAL_FILES := $(wildcard $(PNG_DIR)/**/*.pal)
CARD_JSON    := $(DATA_DIR)/card.json
GENERATED_ASM_DIR := tmp/generated
CARD_NAMES_S := $(GENERATED_ASM_DIR)/card_names.S
CARD_DESCS_S := $(GENERATED_ASM_DIR)/card_descriptions.S
SHOP_JSON    := $(DATA_DIR)/shop.json
SHOP_DATA := $(DATA_DIR)/bin/shop_items.bin

4BPP_FILES := $(patsubst $(PNG_DIR)/%.png, $(PNG_DIR)/%.4bpp, $(PNG_FILES))
GBAPAL_FILES := $(patsubst $(PNG_DIR)/%.png, $(PNG_DIR)/%.gbapal, $(PNG_FILES))

PREPROCESSED_DIR := tmp/preprocessed
PREPROCESSED_ASM_DIR := $(PREPROCESSED_DIR)/asm
PREPROCESSED_ASM_FILES := $(patsubst $(ASM_DIR)/%, $(PREPROCESSED_ASM_DIR)/%, $(wildcard $(ASM_DIR)/*.S))

$(PREPROCESSED_ASM_DIR)/%.S: $(ASM_DIR)/%.S $(ASM_DIR)/macro.inc
	@mkdir -p $(dir $@)
	$(CC) -E -P -x assembler-with-cpp -I $(ASM_DIR) -I src -o $@ $<

$(PNG_DIR)/%.4bpp $(PNG_DIR)/%.gbapal: $(PNG_DIR)/%.png $(PNG_DIR)/%.bitcorr
	$(PNGTOBIN) $< $(word 2,$^) $(PNG_DIR)/$*.4bpp $(PNG_DIR)/$*.gbapal

# $(GBAPAL_FILES): $(PAL_FILES)
# 	$(GFX) $< $@


.PHONY: all clean verify

all: verify

.DEFAULT_GOAL := all

disassemble: $(DISASM_ASM)

$(DISASM_ASM): $(ORIG_ROM)
	python3 tools/disassemble.py $< $@

reassemble: $(OUT_ROM)

$(CARD_NAMES_S) $(CARD_DESCS_S): $(CARD_JSON) $(FORMAT_CARDS)
	@mkdir -p $(GENERATED_ASM_DIR)
	python3 $(FORMAT_CARDS)

$(SHOP_DATA): $(SHOP_JSON) $(FORMAT_SHOP)
	python3 $(FORMAT_SHOP)

$(OUT_ROM): $(ASM_FILES) $(PREPROCESSED_ASM_FILES) $(BIN_FILES) $(CARD_NAMES_S) $(CARD_DESCS_S) $(SHOP_DATA) $(4BPP_FILES) $(GBAPAL_FILES) $(LINKER_SCRIPT)
	$(AS) -march=armv4t -mcpu=arm7tdmi -I $(SRC_DIR) -I $(BIN_DIR) -I $(DATA_DIR)/bin -I $(PNG_DIR) -I $(PREPROCESSED_ASM_DIR) -I $(GENERATED_ASM_DIR) -I $(ASM_DIR)  $(ROM_ASM) -o tmp/temp.o
	$(LD) -T $(LINKER_SCRIPT) tmp/temp.o -o tmp/temp.elf
	$(OBJCOPY) -O binary tmp/temp.elf $@
	rm tmp/temp.o tmp/temp.elf
	@# Ensure exact size match
	truncate -r $(ORIG_ROM) $@

verify: $(OUT_ROM)
	@cmp_out=$$(mktemp); \
	cmp -l $(ORIG_ROM) $(OUT_ROM) > $$cmp_out; \
	status=$$?; \
	if [ $$status -eq 0 ]; then \
		rm -f $$cmp_out; \
		echo "Perfect match!"; \
	else \
		echo "Differences found"; \
		awk '{a=strtonum("0"$$2); b=strtonum("0"$$3); printf "%08X %02X %02X\n", $$1, a, b}' $$cmp_out; \
		wc -l < $$cmp_out; \
		rm -f $$cmp_out; \
		exit 1; \
	fi

clean:
	rm -f $(DISASM_ASM) $(OUT_ROM) temp.*
