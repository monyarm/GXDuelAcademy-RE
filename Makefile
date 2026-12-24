# Resolve bash from PATH (NixOS has no /bin/bash).
SHELL:=$(shell command -v bash || echo /bin/bash) -O globstar
# Tools
AS := arm-none-eabi-as
CC := arm-none-eabi-gcc  # For preprocessing
LD := arm-none-eabi-ld
OBJCOPY := arm-none-eabi-objcopy
NM := arm-none-eabi-nm
FORMAT_CARDS := tools/format_cards.py
FORMAT_SHOP  := tools/format_shop.py
PREPROCESSOR := tools/preprocessor.py

# Files
STAMP_DIR := tmp/stamps
# Region variants: inputs (override on the command line as needed) and outputs.
# A checkout with only one region ROM builds that region: the available ROMs
# are detected and all base extraction reads the base region (first available
# in US, EU, JP order unless REGION=... is given on the command line).
REGIONS := us eu jp
ROM_us ?= roms/us.gba
ROM_eu ?= roms/eu.gba
ROM_jp ?= roms/jp.gba
AVAILABLE_REGIONS := $(foreach r,$(REGIONS),$(if $(wildcard $(ROM_$r)),$r))
ifeq ($(origin REGION),command line)
BUILD_REGIONS := $(REGION)
BASE_REGION := $(REGION)
else
BUILD_REGIONS := $(AVAILABLE_REGIONS)
BASE_REGION := $(if $(filter us,$(BUILD_REGIONS)),us,$(if $(filter eu,$(BUILD_REGIONS)),eu,$(firstword $(BUILD_REGIONS))))
endif
ifeq ($(strip $(BASE_REGION)),)
BASE_REGION := us
endif
BASE_ROM := $(ROM_$(BASE_REGION))
ORIG_ROM := $(BASE_ROM)
export GXDA_REGION := $(BASE_REGION)
REGION_OUT := $(foreach r,$(BUILD_REGIONS),rebuilt_$(r).gba)
DISASM_ASM := tmp/rom.s
OUT_BASE := tmp/rebuilt_base.gba
LINKER_SCRIPT := src/linker.ld

SRC_DIR := src
ASM_DIR := $(SRC_DIR)/asm
BIN_DIR := $(SRC_DIR)/bin
DATA_DIR := $(SRC_DIR)/data
PNG_DIR := $(SRC_DIR)/png
# Derived assembler-ready bins (.4bpp/.8bpp/.gbapal), kept out of src/.
GFX_DIR := tmp/gfx

ASM_FILES := $(shell find $(ASM_DIR) -type f -name "*.s")
ASM_FILES += $(shell find $(ASM_DIR) -type f -name "*.S")
ASM_FILES += $(shell find $(ASM_DIR) -type f -name "*.inc")
ASM_FILES += $(shell find $(ASM_DIR) -type f -name "*.h")
BIN_FILES := $(shell find $(BIN_DIR) -type f -name "*.bin")
PNG_FILES := $(shell find $(PNG_DIR) -type f -name "*.png")
ICON_KEYS := dragon zombie fiend pyro sea-serpent rock machine fish dinosaur \
             insect beast beast-warrior plant aqua warrior winged-beast fairy \
             spellcaster thunder reptile
GENERATED_ASM_DIR := tmp/generated
CARD_ART_BIN := $(GENERATED_ASM_DIR)/card_palettes.bin $(GENERATED_ASM_DIR)/card_bitmaps.bin \
                $(GENERATED_ASM_DIR)/card_thumb_palettes.bin $(GENERATED_ASM_DIR)/card_thumb_bitmaps.bin
CARD_ART_OBJECTS := tmp/obj/card_palettes.o tmp/obj/card_bitmaps.o tmp/obj/card_thumb_palettes.o tmp/obj/card_thumb_bitmaps.o
$(CARD_ART_OBJECTS): tmp/obj/%.o: tmp/generated/%.bin
	$(OBJCOPY) -I binary -O elf32-littlearm -B arm \
	  --rename-section .data=.rom,alloc,load,readonly,data,contents \
	  --add-symbol $*=.rom:0,global --strip-all $< $@
CARD_JSON    := $(DATA_DIR)/card.json
CARD_NAMES_C := $(GENERATED_ASM_DIR)/c_src/card_names.c
CARD_NAMES_JP_C := $(GENERATED_ASM_DIR)/c_src/card_names_jp.c
CARD_DESCS_C := $(GENERATED_ASM_DIR)/c_src/card_descriptions.c
CARD_NAMES_S := $(GENERATED_ASM_DIR)/c/card_names.s
CARD_NAMES_JP_S := $(GENERATED_ASM_DIR)/c/card_names_jp.s
CARD_DESCS_S := $(GENERATED_ASM_DIR)/c/card_descriptions.s
CARD_STATS_C := $(GENERATED_ASM_DIR)/c_src/card_stats.c
CARD_ORDINALS_C := $(GENERATED_ASM_DIR)/c_src/card_ordinals.c
CARD_PASSWORD_KEYS_C := $(GENERATED_ASM_DIR)/c_src/card_password_keys.c
CARD_SORT_RANK_C := $(GENERATED_ASM_DIR)/c_src/card_sort_rank.c
CARD_STATS_S := $(GENERATED_ASM_DIR)/c/card_stats.s
CARD_ORDINALS_S := $(GENERATED_ASM_DIR)/c/card_ordinals.s
CARD_PASSWORD_KEYS_S := $(GENERATED_ASM_DIR)/c/card_password_keys.s
CARD_SORT_RANK_S := $(GENERATED_ASM_DIR)/c/card_sort_rank.s
CHARACTERS_JSON  := $(DATA_DIR)/characters.json
ROSTER_NAMES_C   := $(GENERATED_ASM_DIR)/include/cdata/roster_en_names.inc
ROSTER_TABLES_C  := $(GENERATED_ASM_DIR)/c_src/roster_en_tables.c
ROSTER_TABLES_S  := $(GENERATED_ASM_DIR)/c/roster_en_tables.s
ROSTER_BIO_PTRS_C := $(GENERATED_ASM_DIR)/c_src/roster_en_bio_ptrs.c
ROSTER_BIO_PTRS_S := $(GENERATED_ASM_DIR)/c/roster_en_bio_ptrs.s
ROSTER_REPLY_PTRS_C := $(GENERATED_ASM_DIR)/c_src/roster_en_duel_reply_ptrs.c
ROSTER_REPLY_PTRS_S := $(GENERATED_ASM_DIR)/c/roster_en_duel_reply_ptrs.s
ROSTER_QUOTE_TABLE_C := $(GENERATED_ASM_DIR)/c_src/roster_en_duel_quote_table.c
ROSTER_QUOTE_TABLE_S := $(GENERATED_ASM_DIR)/c/roster_en_duel_quote_table.s
FORMAT_CHARACTERS := tools/format_characters.py
DECKS_DIR        := $(DATA_DIR)/decks
CHAR_DECKS_YDK   := $(wildcard $(DECKS_DIR)/duelist/*.ydk)
STORY_DECKS_YDK  := $(wildcard $(DECKS_DIR)/story/*.ydk)
EVENT_IDS_JSONC  := $(DECKS_DIR)/event_ids.jsonc
GEN_DECKS_YDK    := $(wildcard $(DECKS_DIR)/generic/*.ydk)
DECKS_C          := $(GENERATED_ASM_DIR)/c_src/decks.c
DECKS_S          := $(GENERATED_ASM_DIR)/c/decks.s
DECKS_STORY_C    := $(GENERATED_ASM_DIR)/c_src/decks_story.c
DECKS_STORY_S    := $(GENERATED_ASM_DIR)/c/decks_story.s
DECKS_STORY2_C   := $(GENERATED_ASM_DIR)/c_src/decks_story2.c
DECKS_STORY2_S   := $(GENERATED_ASM_DIR)/c/decks_story2.s
AI_GROUPS_PRE_C  := $(GENERATED_ASM_DIR)/c_src/ai_groups_pre.c
AI_GROUPS_POST_C := $(GENERATED_ASM_DIR)/c_src/ai_groups_post.c $(GENERATED_ASM_DIR)/c_src/ai_groups_post_2.c
AI_GROUPS_PRE_S  := $(GENERATED_ASM_DIR)/c/ai_groups_pre.s
AI_GROUPS_POST_S := $(GENERATED_ASM_DIR)/c/ai_groups_post.s $(GENERATED_ASM_DIR)/c/ai_groups_post_2.s
FORMAT_DECKS     := tools/format_decks.py
SHOP_JSON       := $(DATA_DIR)/shop.json
SHOP_PACKS      := $(wildcard $(DATA_DIR)/shop/*.json)
SHOP_STRINGS_C  := $(GENERATED_ASM_DIR)/c_src/shop_strings.c
SHOP_STRINGS_S  := $(GENERATED_ASM_DIR)/c/shop_strings.s
PACK_DATA_C     := $(GENERATED_ASM_DIR)/c_src/pack_data.c
PACK_DATA_S     := $(GENERATED_ASM_DIR)/c/pack_data.s
PACK_ART_C      := $(GENERATED_ASM_DIR)/c_src/pack_art.c $(GENERATED_ASM_DIR)/c_src/pack_art_small.c
PACK_ART_S      := $(GENERATED_ASM_DIR)/c/pack_art.s $(GENERATED_ASM_DIR)/c/pack_art_small.s
SHOP_OFFSETS_C  := $(GENERATED_ASM_DIR)/c_src/shop_string_offsets.c
SHOP_OFFSETS_S  := $(GENERATED_ASM_DIR)/c/shop_string_offsets.s
LOC_THUMBS_C    := $(GENERATED_ASM_DIR)/c_src/location_thumbs.c
LOC_THUMBS_S    := $(GENERATED_ASM_DIR)/c/location_thumbs.s
ISLAND_MAP_C    := $(GENERATED_ASM_DIR)/c_src/island_map.c
ISLAND_MAP_S    := $(GENERATED_ASM_DIR)/c/island_map.s
SYSTEM_STRING_C := $(GENERATED_ASM_DIR)/c_src/data/text/system_string.c
SYSTEM_STRING_S := $(GENERATED_ASM_DIR)/c/data/text/system_string.s
EXAM_QUESTIONS_C := $(GENERATED_ASM_DIR)/c_src/exam_questions.c
EXAM_QUESTIONS_S := $(GENERATED_ASM_DIR)/c/exam_questions.s
LOCATION_TITLE_C := $(GENERATED_ASM_DIR)/c_src/location_title_ptrs.c $(GENERATED_ASM_DIR)/c_src/room_frame_tiles_table.c $(GENERATED_ASM_DIR)/c_src/room_frame_palette_table.c \
                    $(GENERATED_ASM_DIR)/c_src/location_short_title_ptrs.c
LOCATION_TITLE_S := $(GENERATED_ASM_DIR)/c/location_title_ptrs.s $(GENERATED_ASM_DIR)/c/room_frame_tiles_table.s $(GENERATED_ASM_DIR)/c/room_frame_palette_table.s \
                    $(GENERATED_ASM_DIR)/c/location_short_title_ptrs.s
DUELIST_ART_C   := $(GENERATED_ASM_DIR)/c_src/duelist_art.c
DUELIST_ART_S   := $(GENERATED_ASM_DIR)/c/duelist_art.s
SOUND_ARCHIVE_S := $(GENERATED_ASM_DIR)/obj/sound_archive.o
SOUND_DIRECT_S := $(GENERATED_ASM_DIR)/obj/sound_direct.o
SOUND_DIRECT_WAVS := $(patsubst %,src/audio/direct/%.wav,$(shell python3 -c 'import json; print(*(e["name"] for e in json.load(open("src/data/sfx_direct.json"))))'))
MUSIC_MIDIS := $(wildcard src/audio/music/*.mid)
SOUND_SAMPLE_FILES := $(wildcard src/audio/samples/arc_*.wav)

# Functions decompiled to C: src/c/<name>.c -> agbcc -> tmp/generated/c/<name>.s, included by
# src/linker.ld in place of the function's .S (.text dropped so it stays in the .rom section, .L
# labels namespaced per file).
C_DIR := $(SRC_DIR)/c
C_FILES := $(shell find $(C_DIR) -type f -name "*.c" 2>/dev/null)
C_S_FILES := $(patsubst $(C_DIR)/%.c,$(GENERATED_ASM_DIR)/c/%.s,$(C_FILES))
C_S_FILES += $(SYSTEM_STRING_S) $(SHOP_STRINGS_S) $(CARD_NAMES_S) $(CARD_NAMES_JP_S) $(CARD_DESCS_S) $(EXAM_QUESTIONS_S)
C_S_FILES += $(addprefix $(GENERATED_ASM_DIR)/c/,$(addsuffix .s,duels keyboard field_positions field_grid pda_markers7 pda_markers8 deck_edit_boxes))
C_S_FILES += $(addprefix $(GENERATED_ASM_DIR)/c/,$(addsuffix .s,related_cards fusions rituals upkeep_costs card_stat_text same_name_cards union_partners ai_special_bank contact_fusions banlist password_costs field_bonus card_effects))
C_S_FILES += $(GENERATED_ASM_DIR)/c/tokens_jp.s $(GENERATED_ASM_DIR)/c/tokens.s $(GENERATED_ASM_DIR)/c/token_thumbs.s $(GENERATED_ASM_DIR)/c/lessons.s
C_S_FILES += $(GENERATED_ASM_DIR)/c/data/rom/event_text.s
C_S_FILES += $(GENERATED_ASM_DIR)/c/data/text/debug_strings.s
C_S_FILES += $(GENERATED_ASM_DIR)/c/data/text/duelist_names.s
C_S_FILES += $(GENERATED_ASM_DIR)/c/data/rom/L_0817D7B06.s
C_S_FILES += $(GENERATED_ASM_DIR)/c/data/rom/table_17D7A44.s
C_S_FILES += $(GENERATED_ASM_DIR)/c/data/rom/str_licensed_by_nintendo.s
C_S_FILES += $(GENERATED_ASM_DIR)/c/data/rom/table_17EDD44.s
C_S_FILES += $(CARD_STATS_S) $(CARD_ORDINALS_S) $(CARD_PASSWORD_KEYS_S) $(CARD_SORT_RANK_S) $(GENERATED_ASM_DIR)/c/math_tables.s $(GENERATED_ASM_DIR)/c/toupper_table.s $(GENERATED_ASM_DIR)/c/mask_bit_lists.s $(GENERATED_ASM_DIR)/c/npc_schedules.s
C_S_FILES += $(GENERATED_ASM_DIR)/c/data/rom/deck_screen_records.s $(GENERATED_ASM_DIR)/c/data/rom/lesson_titles.s $(GENERATED_ASM_DIR)/c/data/rom/rom_152AAA8.s $(GENERATED_ASM_DIR)/c/data/rom/rom_17D6184.s $(GENERATED_ASM_DIR)/c/data/rom/rom_17D633C.s
C_S_FILES +=        $(GENERATED_ASM_DIR)/c/data/rom/D_097F2D84.s $(GENERATED_ASM_DIR)/c/data/rom/D_097F2F8C.s   $(GENERATED_ASM_DIR)/c/data/rom/blue_box_set.s $(GENERATED_ASM_DIR)/c/data/rom/clock_day_icons.s $(GENERATED_ASM_DIR)/c/data/rom/color_ramp_153DD54.s $(GENERATED_ASM_DIR)/c/data/rom/duel_text_just_a_moment_layouts.s $(GENERATED_ASM_DIR)/c/data/rom/duel_text_just_a_moment_tiles.s $(GENERATED_ASM_DIR)/c/data/rom/duel_text_phases_layouts.s $(GENERATED_ASM_DIR)/c/data/rom/duel_text_phases_tiles.s $(GENERATED_ASM_DIR)/c/data/rom/duel_text_surrender_layouts.s $(GENERATED_ASM_DIR)/c/data/rom/duel_text_surrender_tiles.s $(GENERATED_ASM_DIR)/c/data/rom/duel_text_time_is_up_layouts.s $(GENERATED_ASM_DIR)/c/data/rom/duel_text_time_is_up_tiles.s $(GENERATED_ASM_DIR)/c/data/rom/island_map_sprites_a.s $(GENERATED_ASM_DIR)/c/data/rom/island_map_sprites_b.s $(GENERATED_ASM_DIR)/c/data/rom/island_map_sprites_c.s $(GENERATED_ASM_DIR)/c/data/rom/island_map_sprites_d.s $(GENERATED_ASM_DIR)/c/data/rom/location_banner_set.s $(GENERATED_ASM_DIR)/c/data/rom/message_window_set.s $(GENERATED_ASM_DIR)/c/data/rom/palettes_unused_126FD70.s $(GENERATED_ASM_DIR)/c/data/rom/palettes_unused_14F4664.s $(GENERATED_ASM_DIR)/c/data/rom/puzzle_plate_palettes.s $(GENERATED_ASM_DIR)/c/data/rom/puzzle_plate_tiles.s $(GENERATED_ASM_DIR)/c/data/rom/result_banner_images.s $(GENERATED_ASM_DIR)/c/data/rom/result_banner_palettes.s $(GENERATED_ASM_DIR)/c/data/rom/rom_1467B80.s $(GENERATED_ASM_DIR)/c/data/rom/rom_17F0CE8.s $(GENERATED_ASM_DIR)/c/data/rom/skip_arrows_ptrs.s  $(GENERATED_ASM_DIR)/c/data/rom/tile_grid_unused.s
C_S_FILES += $(addprefix $(GENERATED_ASM_DIR)/c/,$(addsuffix .s,island_areas pda_mails sfx_direct field_stamps help_texts_table calendar_tables credits_tables demo_duels_tables debug_menu_tables starter_decks starter_deck_table))
C_S_FILES += $(PACK_DATA_S) $(PACK_ART_S) $(SHOP_OFFSETS_S) $(DUELIST_ART_S)
C_S_FILES += $(DECKS_S) $(DECKS_STORY_S) $(DECKS_STORY2_S)
C_S_FILES +=        $(GENERATED_ASM_DIR)/c/data/rom/table_17F322C.s 
# The game code matches old_agbcc.  A file whose first line is `// compiler: agbcc` (the sound
# library) is built with pret's newer agbcc, `// compiler: agbcc_arm` with its ARM-mode build
# (its output gets `.arm`: the object wrapper is Thumb).  A `// flags: ...` line among the first
# two replaces -O2 (it may add more flags, e.g. -O2 -mno-thumb-interwork, which then wins).
AGBCC_DIR := tools/agbcc/bin
AGBCC_FLAGS = -mthumb-interwork $(or $(shell head -2 $(1) | sed -n 's|^// flags: ||p'),-O2)
AGBCC_FOR = $(AGBCC_DIR)/$(or $(shell head -1 $(1) | sed -n 's@^// compiler: \(agbcc\|agbcc_arm\)$$@\1@p'),old_agbcc)

# cpp records the headers each file really includes (-MD -MP), so a header edit
# rebuilds only the files that include it.
# $(1): extra cpp flags (a region's -DREGION_<R>=1), $(2): the dependency file.
define COMPILE_C
	@mkdir -p $(@D)
	set -o pipefail; $(CC) -E -P -x c $(1) -I src/include -I $(GENERATED_ASM_DIR)/include -MD -MP -MT $@ -MF $(2) $< | $(call AGBCC_FOR,$<) $(call AGBCC_FLAGS,$<) -o - \
	  | sed -e '/^\.gcc2_compiled\./d' -e '/^\.text$$/d' -e '/^\s*\.section\s\+\.rodata$$/d' -e 's/\.L\([0-9A-Za-z_]\+\)/.L_c_$(subst /,_,$*)_\1/g' \
	    $(if $(findstring agbcc_arm,$(call AGBCC_FOR,$<)),-e '1i .arm') > $@
endef
$(GENERATED_ASM_DIR)/c/%.s: $(C_DIR)/%.c | $(TYPES_H) $(ENUM_HEADERS) $(CARD_IDS_H) $(STRING_HEADERS) $(STAMP_DIR)/format_card_traits.stamp $(STAMP_DIR)/format_card_categories.stamp $(STAMP_DIR)/format_location_titles.stamp $(STAMP_DIR)/format_effect_event_names.stamp $(STAMP_DIR)/format_character_pda_icons.stamp
	$(call COMPILE_C,,$(@:.s=.d))
$(GENERATED_ASM_DIR)/c/%.s: $(GENERATED_ASM_DIR)/c_src/%.c | $(TYPES_H) $(ENUM_HEADERS) $(CARD_IDS_H) $(STRING_HEADERS)
	$(call COMPILE_C,,$(@:.s=.d))

$(GENERATED_ASM_DIR)/c_src/%.c: $(STAMP_DIR)/format_%.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }
$(GENERATED_ASM_DIR)/c_src/data/rom/%.c: $(DATA_DIR)/misc/%.json tools/format_data_file.py tools/gxda/cdata.py
	@mkdir -p $(@D)
	python3 tools/format_data_file.py $< $@
$(GENERATED_ASM_DIR)/c_src/pda_markers7.c $(GENERATED_ASM_DIR)/c_src/pda_markers8.c: $(STAMP_DIR)/format_pda_points.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }
$(GENERATED_ASM_DIR)/c_src/related_cards.c $(GENERATED_ASM_DIR)/c_src/fusions.c $(GENERATED_ASM_DIR)/c_src/rituals.c $(GENERATED_ASM_DIR)/c_src/upkeep_costs.c $(GENERATED_ASM_DIR)/c_src/card_stat_text.c $(GENERATED_ASM_DIR)/c_src/same_name_cards.c $(GENERATED_ASM_DIR)/c_src/union_partners.c $(GENERATED_ASM_DIR)/c_src/ai_special_bank.c $(GENERATED_ASM_DIR)/c_src/contact_fusions.c $(GENERATED_ASM_DIR)/c_src/banlist.c $(GENERATED_ASM_DIR)/c_src/password_costs.c $(GENERATED_ASM_DIR)/c_src/field_bonus.c $(GENERATED_ASM_DIR)/c_src/card_effects.c : $(STAMP_DIR)/card_tables.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

$(C_S_FILES:.s=.d): ;
-include $(C_S_FILES:.s=.d)

PREPROCESSED_DIR := tmp/preprocessed
PREPROCESSED_ASM_DIR := $(PREPROCESSED_DIR)/asm
PREPROCESSED_ASM_FILES := $(filter %.S, $(patsubst $(ASM_DIR)/%, $(PREPROCESSED_ASM_DIR)/%, $(ASM_FILES)))
PREPROCESSED_ASM_SYM := $(filter-out %.S, $(patsubst $(ASM_DIR)/%, $(PREPROCESSED_ASM_DIR)/%, $(ASM_FILES)))

SNIPPET_SRC_DIR := $(ASM_DIR)/original_code
SNIPPET_OUT_DIR := $(GENERATED_ASM_DIR)/original_code
SNIPPET_C_FILES := $(shell find $(SNIPPET_SRC_DIR) -type f -name "*.c")
SNIPPET_S_FILES := $(patsubst $(SNIPPET_SRC_DIR)/%.c, $(SNIPPET_OUT_DIR)/%.c.s, $(SNIPPET_C_FILES))

# Never keep a partially-written target after a failed recipe.
.DELETE_ON_ERROR:

print-%:
	@echo '$* = $($*)'
	@echo 'origin = $(origin $*)'

$(PREPROCESSED_ASM_DIR)/%.S: $(ASM_DIR)/%.S $(PREPROCESSOR)
	@mkdir -p $(dir $@)
	cat $< | $(PREPROCESSOR) $< | $(CC) -E -P -x assembler-with-cpp -I $(ASM_DIR) -I $(GENERATED_ASM_DIR) -I src -MT $@ -MD -MF $(PREPROCESSED_ASM_DIR)/$*.d - > $@

# Note: GAS-level `.include`s (const.inc, data/text/*.S, generated files)
# are invisible to cpp -MD; they are covered by ASM_FILES and the generated
# prerequisites on the $(OUT_BASE) link rule.
DEPFILES := $(shell find $(PREPROCESSED_ASM_DIR) -name '*.d' 2>/dev/null)
ifneq ($(DEPFILES),)
include $(DEPFILES)
endif

# This is a generic pattern rule for anything in the directory.
# Because the .S rule is more specific, it will take precedence for .S files.
$(PREPROCESSED_ASM_DIR)/%: $(ASM_DIR)/%
	@mkdir -p $(dir $@)
	@echo "Symlinking $< to $@"
	ln -sf $(abspath $<) $@

$(SNIPPET_OUT_DIR)/%.c.s: $(SNIPPET_SRC_DIR)/%.c tools/c_snippet.py
	@mkdir -p $(dir $@)
	python3 tools/c_snippet.py $< $@

# Icon graphics are extracted from the ROM (PNGs land in
# src/png/icons/type/, gitignored). See tools/export_icons.py.
#
# Card artwork is likewise extracted into src/png/cards/ (gitignored).
# See tools/export_card_art.py.
# The type registries are committed source data (src/data/*.csv); their
# extractor is an explicit reset tool (`make export-types`).
TYPES_CSVS := $(DATA_DIR)/races.csv $(DATA_DIR)/attributes.csv \
              $(DATA_DIR)/categories.csv $(DATA_DIR)/spelltrap_subtypes.csv \
              $(DATA_DIR)/races_obsolete.csv

$(STAMP_DIR)/export_icons.stamp: tools/export_icons.py $(DATA_DIR)/races.csv $(DATA_DIR)/icon_sets.jsonc $(ORIG_ROM)
	@mkdir -p $(STAMP_DIR)
	python3 tools/export_icons.py
	@touch $@

# Attribute icon sets (src/data/icon_sets.jsonc): keys <set>/<name>.
ICON_SET_KEYS := $(shell python3 -c 'import sys; sys.path.insert(0, "tools"); from export_icons import icon_sets; print(" ".join(f"{s}/{k}" for s, i in icon_sets().items() for k, _, _ in i))')
ICON_SET_NAMES := $(shell python3 -c 'import sys; sys.path.insert(0, "tools"); from export_icons import icon_sets; print(" ".join(icon_sets()))')
ICON_SETS_C := $(foreach s,$(ICON_SET_NAMES),$(GENERATED_ASM_DIR)/c_src/icon_set_$(s).c)
ICON_SETS_S := $(foreach s,$(ICON_SET_NAMES),$(GENERATED_ASM_DIR)/c/icon_set_$(s).s)
ICON_ASSETS := $(foreach key,$(addprefix type/,$(ICON_KEYS)) $(ICON_SET_KEYS),$(PNG_DIR)/icons/$(key).png)

$(ICON_ASSETS): $(STAMP_DIR)/export_icons.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

# Card artwork: extracted PNGs named after the zero-padded
# card passwords (see tools/export_card_art.py).  Stems come from the
# committed card.json.
ifneq ($(wildcard $(CARD_JSON)),)
CARD_ART_STEMS := $(shell python3 -c 'import sys; sys.path.insert(0, "tools"); from gxda import cards as c; print(" ".join(c.art_file_stems(c.load())))')
endif

$(STAMP_DIR)/export_card_art.stamp: tools/export_card_art.py $(CARD_JSON) $(ORIG_ROM)
	@mkdir -p $(STAMP_DIR)
	python3 tools/export_card_art.py
	@touch $@

CARD_ART_ASSETS := $(foreach d,cards card_thumbs,$(foreach stem,$(CARD_ART_STEMS),$(PNG_DIR)/$(d)/$(stem).png))

$(CARD_ART_ASSETS): $(STAMP_DIR)/export_card_art.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

.SECONDEXPANSION:

# Assembler-ready raw bins are derived per image by pngtobin, which
# replays palette bit 15 from the PNG's gXPh chunk (a missing chunk or
# bit means 0).  Grouped-target
# pattern rules: editing one PNG refreshes exactly its own bin pair;
# nothing else is reconverted.  Icons are 16x16 4bpp, card art 80x80
# 8bpp.  Delete a bin pair (or touch its PNG) to refresh it.
$(GFX_DIR)/icons/%.4bpp $(GFX_DIR)/icons/%.gbapal &: \
		$(PNG_DIR)/icons/%.png tools/pngtobin tools/pngpad.py
	python3 tools/pngpad.py "$<" "$(GFX_DIR)/icons/$*.png"
	tools/pngtobin "$(GFX_DIR)/icons/$*.png" 4 16 "$(GFX_DIR)/icons/$*"

$(GFX_DIR)/cards/%.8bpp $(GFX_DIR)/cards/%.gbapal &: \
		$(PNG_DIR)/cards/%.png tools/pngtobin
	tools/pngtobin "$<" 8 64 "$(GFX_DIR)/cards/$*"

$(GFX_DIR)/card_thumbs/%.8bpp $(GFX_DIR)/card_thumbs/%.gbapal &: \
		$(PNG_DIR)/card_thumbs/%.png tools/pngtobin
	tools/pngtobin "$<" 8 32 "$(GFX_DIR)/card_thumbs/$*"

# Booster-pack art: extracted PNGs named after the
# slugified pack names from src/data/shop/ (see tools/export_card_packs.py).
ifneq ($(SHOP_PACKS),)
PACK_ART_STEMS := $(shell python3 -c 'import sys; sys.path.insert(0, "tools"); from gxda import shop as s; print(" ".join(s.pack_art_stems(s.packs())))')
endif

$(STAMP_DIR)/export_card_packs.stamp: tools/export_card_packs.py $(SHOP_PACKS) $(ORIG_ROM)
	@mkdir -p $(STAMP_DIR)
	python3 tools/export_card_packs.py
	@touch $@

PACK_ART_ASSETS := $(foreach stem,$(PACK_ART_STEMS),$(PNG_DIR)/packs/$(stem).png $(PNG_DIR)/packs/small/$(stem).png)

$(PACK_ART_ASSETS): $(STAMP_DIR)/export_card_packs.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

# Pack images are trimmed of blank right/bottom space; pad them back first.
$(GFX_DIR)/packs/small/%.8bpp $(GFX_DIR)/packs/small/%.gbapal &: \
		$(PNG_DIR)/packs/small/%.png tools/pngtobin tools/pngpad.py
	python3 tools/pngpad.py "$<" "$(GFX_DIR)/packs/small/$*.png" 48 72
	tools/pngtobin "$(GFX_DIR)/packs/small/$*.png" 8 48 "$(GFX_DIR)/packs/small/$*"

$(GFX_DIR)/packs/%.8bpp $(GFX_DIR)/packs/%.gbapal &: \
		$(PNG_DIR)/packs/%.png tools/pngtobin tools/pngpad.py
	python3 tools/pngpad.py "$<" "$(GFX_DIR)/packs/$*.png" 64 88
	tools/pngtobin "$(GFX_DIR)/packs/$*.png" 8 48 "$(GFX_DIR)/packs/$*"

PACK_ART_BINS := $(foreach stem,$(PACK_ART_STEMS),$(foreach d,packs packs/small,$(GFX_DIR)/$(d)/$(stem).8bpp \
                  $(GFX_DIR)/$(d)/$(stem).gbapal))

$(STAMP_DIR)/export_locations.stamp: tools/export_locations.py $(DATA_DIR)/locations.jsonc $(ORIG_ROM)
	@mkdir -p $(STAMP_DIR)
	python3 tools/export_locations.py
	@touch $@

# the PNG names hold spaces and parentheses, so an edited one forces the step
$(STAMP_DIR)/locations_bins.stamp: $(STAMP_DIR)/export_locations.stamp tools/convert_locations.py $(if $(shell find $(PNG_DIR)/locations -name '*.png' -newer $(STAMP_DIR)/locations_bins.stamp 2>/dev/null | head -1),FORCE)
	python3 tools/convert_locations.py
	@touch $@

# Duelist portraits: extracted PNGs named <slug>_v<k>
# from src/data/characters.json ids 0..28 (see tools/export_duelists.py).
# <slug>_v<k> art names; slot and variant counts are read from the ROM.
DUELIST_ART := $(shell python3 -c 'import sys; sys.path.insert(0, "tools"); from gxda import duelists as d; print(" ".join(d.sheet_names()))')

$(STAMP_DIR)/export_duelists.stamp: tools/export_duelists.py tools/gxda/characters.py tools/gxda/duelists.py $(CHARACTERS_JSON) $(ORIG_ROM)
	@mkdir -p $(STAMP_DIR)
	python3 tools/export_duelists.py
	@touch $@

DUELIST_ASSETS := $(foreach a,$(DUELIST_ART),$(PNG_DIR)/duelists/$(a).png)

$(DUELIST_ASSETS): $(STAMP_DIR)/export_duelists.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

$(GFX_DIR)/duelists/%.8bpp $(GFX_DIR)/duelists/%.gbapal &: \
		$(PNG_DIR)/duelists/%.png tools/pngtobin
	python3 tools/pngpad.py "$<" "$(GFX_DIR)/duelists/$*.png"
	tools/pngtobin "$(GFX_DIR)/duelists/$*.png" 8 64 "$(GFX_DIR)/duelists/$*"

DUELIST_BINS := $(foreach a,$(DUELIST_ART),$(GFX_DIR)/duelists/$(a).8bpp $(GFX_DIR)/duelists/$(a).gbapal)

ICON_BINS := $(foreach key,$(addprefix type/,$(ICON_KEYS)) $(ICON_SET_KEYS),$(GFX_DIR)/icons/$(key).4bpp \
              $(GFX_DIR)/icons/$(key).gbapal)
CARD_ART_BINS := $(foreach d,cards card_thumbs,$(foreach stem,$(CARD_ART_STEMS),$(GFX_DIR)/$(d)/$(stem).8bpp \
                  $(GFX_DIR)/$(d)/$(stem).gbapal))


.PHONY: all clean verify reassemble disassemble diff-generated check-tools hooks format format-check \
        export-data export-types export-cards export-shop export-datasets \
        export-ai-groups export-starter-decks export-tokens export-font export-sound-data

check-tools:
	python3 tools/selftest.py

# C through clang-format (.clang-format), asm through tools/asmfmt.py; gba_bits.h is
# generated by tools/gen_gba_bits.py and keeps its own layout
FORMAT_C = $(filter-out src/include/gba/gba_bits.h,$(shell git ls-files 'src/c/*.c' 'src/include/*.h' 'src/include/**/*.h'))
format:
	clang-format -i $(FORMAT_C)
	python3 tools/asmfmt.py
format-check:
	clang-format --dry-run --Werror $(FORMAT_C)
	python3 tools/asmfmt.py --check

# Use the repo's git hooks (tools/hooks: pre-commit formats the staged sources and refreshes the README coverage block).
hooks:
	git config core.hooksPath tools/hooks

diff-generated:
	@python3 tools/check_generated.py .baseline/generated

all: verify

.DEFAULT_GOAL := all

disassemble: $(DISASM_ASM)

$(DISASM_ASM): $(ORIG_ROM)
	python3 tools/disassemble.py $< $@

reassemble: $(REGION_OUT)

# Multi-output generators run once per stamp; every real output depends on
# the stamp. This avoids the classic make pitfall where a recipe listed with
# several targets runs once per target (racing under -j), and gives outputs
# that only exist as recipe side effects (e.g. ai_groups_post.S) a real
# dependency chain.

# Explicit reset targets for the committed source data (ROM-extracted
# vanilla values overwrite local edits).  Normal builds never run these.
export-data:
	$(MAKE) export-types
	$(MAKE) export-cards
	$(MAKE) export-shop
	$(MAKE) export-datasets
	$(MAKE) export-ai-groups
	$(MAKE) export-starter-decks
	$(MAKE) export-tokens
	$(MAKE) export-font
	$(MAKE) export-sound-data

export-types:
	python3 tools/export_type_names.py --force
export-cards: $(TYPES_CSVS) $(ORIG_ROM) $(ROM_jp)
	python3 tools/export_cards.py --force --jp-rom $(ROM_jp)
export-shop: $(CARD_JSON) $(ORIG_ROM)
	python3 tools/export_shop.py --force
export-datasets:
	@for name in $(filter-out tokens duels,$(COMMITTED_JSON_DATASETS)); do python3 tools/export_$$name.py --force || exit 1; done
export-ai-groups:
	python3 tools/export_ai_groups.py --force
export-starter-decks: $(CARD_JSON)
	python3 tools/export_starter_decks.py --force
export-tokens: $(CARD_JSON)
	python3 tools/export_tokens.py --force
export-font:
	python3 tools/export_font.py --force
export-sound-data:
	python3 tools/format_sound_tables.py --export

$(STAMP_DIR)/format_types.stamp: $$(ICON_BINS) $(TYPES_CSVS) tools/format_types.py tools/gxda/cdata.py tools/gxda/textcodec.py
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	python3 tools/format_types.py
	@touch $@

TYPES_S := $(GENERATED_ASM_DIR)/c/types_icons.s \
           $(GENERATED_ASM_DIR)/c/types_ptr_table_main.s $(GENERATED_ASM_DIR)/c/types_ptr_table_ui.s
C_S_FILES += $(TYPES_S)
TYPES_C := $(addprefix $(GENERATED_ASM_DIR)/include/cdata/,types_race_names.inc \
             types_attr_names.inc types_attr_names_2.inc types_subtype_names.inc \
             types_race_names_2.inc) \
           $(GENERATED_ASM_DIR)/c_src/types_icons.c \
           $(GENERATED_ASM_DIR)/c_src/types_ptr_table_main.c \
           $(GENERATED_ASM_DIR)/c_src/types_ptr_table_ui.c
TYPES_INC := $(GENERATED_ASM_DIR)/types.inc
# PACK_* and DUEL_* equates, with the enum headers (tools/format_enums.py)
PACKS_INC := $(GENERATED_ASM_DIR)/packs.inc $(GENERATED_ASM_DIR)/duels.inc
# the same names as C enums, on the C include path (tmp/generated/include)
TYPES_H := $(GENERATED_ASM_DIR)/include/card_types.h

# Field offsets of the RAM block structs (`.equ <Struct>_<field>, off`, included by const.inc),
# read from the DWARF of src/include/structs/*.h; rewritten only when they change.
STRUCT_OFFSETS_INC := $(GENERATED_ASM_DIR)/struct_offsets.inc
$(STAMP_DIR)/struct_offsets.stamp: $(wildcard src/include/*.h src/include/gba/*.h src/include/structs/*.h) tools/gxda/structs.py | $(TYPES_H)
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	PYTHONPATH=tools python3 -m gxda.structs
	@touch $@
$(STRUCT_OFFSETS_INC): $(STAMP_DIR)/struct_offsets.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }
# one file per struct (struct_offsets/<Struct>.inc, rewritten only when it changes): the object
# wrapper includes the ones its source names, so a header edit reassembles only their users
$(GENERATED_ASM_DIR)/struct_offsets/%.inc: $(STAMP_DIR)/struct_offsets.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

$(TYPES_C) $(TYPES_INC) $(TYPES_H): $(STAMP_DIR)/format_types.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

$(STAMP_DIR)/format_cards.stamp: $(CARD_JSON) $(FORMAT_CARDS) $(TYPES_CSVS) $(DATA_DIR)/regions.jsonc tools/gxda/cards.py tools/gxda/cardtext.py tools/gxda/cdata.py tools/gxda/jsonc.py tools/gxda/textcodec.py $(CARD_ART_BINS)
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	python3 $(FORMAT_CARDS)
	@touch $@

$(CARD_NAMES_C) $(CARD_NAMES_JP_C) $(CARD_DESCS_C) $(CARD_STATS_C) $(CARD_ORDINALS_C) $(CARD_PASSWORD_KEYS_C) $(CARD_SORT_RANK_C) $(CARD_ART_BIN): $(STAMP_DIR)/format_cards.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

# The generated art binaries concatenate the derived card-art bins.
$(CARD_ART_BIN): $(CARD_ART_BINS)

# The generated pack_art.S incbins the derived pack-art bins; make
# sure those exist (and are current) before assembling.
$(PACK_ART_C): $(PACK_ART_BINS)

C_S_FILES += $(LOC_THUMBS_S) $(ISLAND_MAP_S)
$(LOC_THUMBS_C): tools/format_locations.py tools/gxda/cdata.py $(DATA_DIR)/locations.jsonc $(STAMP_DIR)/format_locations.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

$(STAMP_DIR)/format_locations.stamp: tools/format_locations.py tools/gxda/locations.py tools/gxda/cdata.py $(DATA_DIR)/locations.jsonc $(STAMP_DIR)/locations_bins.stamp
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	python3 tools/format_locations.py
	@touch $@

$(ISLAND_MAP_C): $(STAMP_DIR)/island_map.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

$(STAMP_DIR)/format_location_titles.stamp: tools/format_location_titles.py tools/gxda/locations.py $(DATA_DIR)/locations.jsonc
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	python3 tools/format_location_titles.py
	@touch $@

$(LOCATION_TITLE_C): $(STAMP_DIR)/format_location_titles.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }
C_S_FILES += $(LOCATION_TITLE_S)

$(DUELIST_ART_C): tools/format_duelists.py $(CHARACTERS_JSON) $(STAMP_DIR)/format_duelists.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

$(STAMP_DIR)/format_duelists.stamp: tools/format_duelists.py tools/gxda/characters.py tools/gxda/duelists.py $(CHARACTERS_JSON) $(DUELIST_BINS)
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	python3 tools/format_duelists.py
	@touch $@

# duelist_art.S incbins the derived portrait bins.
$(DUELIST_ART_C): $(DUELIST_BINS)

$(STAMP_DIR)/export_sound_direct.stamp: tools/export_sound.py tools/gxda/sound.py $(DATA_DIR)/sfx_direct.json $(ORIG_ROM)
	@mkdir -p $(STAMP_DIR)
	python3 tools/export_sound.py direct
	@touch $@

$(SOUND_DIRECT_WAVS): $(STAMP_DIR)/export_sound_direct.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

$(SOUND_DIRECT_S) $(SOUND_ARCHIVE_S): $(STAMP_DIR)/format_sound.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

$(STAMP_DIR)/format_sound.stamp: tools/format_sound.py tools/gxda/sound.py tools/gxda/elfobj.py $(DATA_DIR)/sfx_direct.json $(ORIG_ROM) $(SOUND_SAMPLE_FILES) $(SOUND_DIRECT_WAVS)
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	python3 tools/format_sound.py
	@touch $@

$(STAMP_DIR)/format_shop.stamp: $(PACK_ART_BINS) $(SHOP_PACKS) $(FORMAT_SHOP) $(CARD_JSON) tools/gxda/cdata.py tools/gxda/textcodec.py $(STAMP_DIR)/format_cards.stamp
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	python3 $(FORMAT_SHOP)
	@touch $@

$(SHOP_STRINGS_C) $(PACK_DATA_C) $(PACK_ART_C) $(SHOP_OFFSETS_C): $(STAMP_DIR)/format_shop.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

ROSTER_FILES := $(ROSTER_NAMES_C) $(ROSTER_TABLES_C) $(ROSTER_BIO_PTRS_C) $(ROSTER_REPLY_PTRS_C) $(ROSTER_QUOTE_TABLE_C) $(addprefix $(GENERATED_ASM_DIR)/include/cdata/,roster_en_bios.inc roster_en_duel_quotes.inc)
C_S_FILES += $(ROSTER_TABLES_S) $(ROSTER_BIO_PTRS_S) $(ROSTER_REPLY_PTRS_S) $(ROSTER_QUOTE_TABLE_S)

$(STAMP_DIR)/format_characters.stamp: $(CHARACTERS_JSON) $(DATA_DIR)/duel_quote_situations.jsonc $(FORMAT_CHARACTERS) tools/gxda/cdata.py tools/gxda/textcodec.py tools/gxda/events.py tools/gxda/eventtext.py
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	python3 $(FORMAT_CHARACTERS)
	@touch $@

$(ROSTER_FILES): $(STAMP_DIR)/format_characters.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

$(STAMP_DIR)/format_decks.stamp: $(CHAR_DECKS_YDK) $(GEN_DECKS_YDK) $(STORY_DECKS_YDK) $(EVENT_IDS_JSONC) $(CARD_JSON) $(CHARACTERS_JSON) $(FORMAT_DECKS) tools/gxda/story_decks.py $(STAMP_DIR)/format_cards.stamp
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	python3 $(FORMAT_DECKS)
	@touch $@

$(DECKS_C) $(DECKS_STORY_C) $(DECKS_STORY2_C): $(STAMP_DIR)/format_decks.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

$(STAMP_DIR)/format_ai_groups.stamp: $(wildcard $(DATA_DIR)/ai_groups/*.json) $(wildcard $(DATA_DIR)/ai_groups/jp/*.json) $(CARD_JSON) tools/format_ai_groups.py tools/gxda/ai_lists.py tools/gxda/events.py $(STAMP_DIR)/format_cards.stamp
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	python3 tools/format_ai_groups.py
	@touch $@

$(AI_GROUPS_PRE_C) $(AI_GROUPS_POST_C): $(STAMP_DIR)/format_ai_groups.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

# Tiled scenes: composed PNG + JSON per `.include "<dir>/<name>.S"   @ 0xOFFSET`
# entry of src/linker.ld or include of a data source, dir scenes or ui (tools/export_scenes.py, tools/gxda/scenes.py).
SCENES_LAYOUT := $(LINKER_SCRIPT) $(shell find $(ASM_DIR)/data -name '*.S')
SCENE_FILES := $(shell python3 -c 'import sys; sys.path.insert(0, "tools"); from gxda import scenes as s; print(" ".join(e["stem"] for e in s.entries()))')
SCENE_SRC := $(foreach f,$(SCENE_FILES),$(PNG_DIR)/$(f).png $(PNG_DIR)/$(f).json)
SCENE_ENTRY_STEMS := $(shell python3 -c 'import sys; sys.path.insert(0, "tools"); from gxda import scenes; print(" ".join(e["stem"] for e in scenes.declared_entries()))')
SCENE_TABLE_NAMES := $(shell python3 -c 'import sys; sys.path.insert(0, "tools"); from gxda import scenes; print(" ".join(scenes.tables()))')
SCENE_C := $(addprefix $(GENERATED_ASM_DIR)/c_src/,$(addsuffix .c,$(SCENE_ENTRY_STEMS) $(foreach n,$(SCENE_TABLE_NAMES),scenes/$(n) scenes/$(n)_table)))
SCENE_S := $(addprefix $(GENERATED_ASM_DIR)/c/,$(addsuffix .s,$(SCENE_ENTRY_STEMS) $(foreach n,$(SCENE_TABLE_NAMES),scenes/$(n) scenes/$(n)_table)))
C_S_FILES += $(SCENE_S)

$(STAMP_DIR)/export_scenes.stamp: tools/export_scenes.py tools/gxda/scenes.py tools/gxda/pngio.py $(SCENES_LAYOUT) $(DATA_DIR)/scene_tables.jsonc $(ORIG_ROM)
	@mkdir -p $(STAMP_DIR)
	python3 tools/export_scenes.py
	@touch $@

$(SCENE_SRC): $(STAMP_DIR)/export_scenes.stamp
# Scene bins are format_scenes.py outputs, not PNG-to-bin conversions: claim them so the
# $(GFX_DIR)/ui|fx|sprites pattern rules (ui sheets) never try to build them; objects
# list them as dependencies (as --MD).
SCENE_BINS := $(foreach f,$(SCENE_FILES),$(GFX_DIR)/$(f).gbapal $(GFX_DIR)/$(f).4bpp $(GFX_DIR)/$(f).8bpp $(wildcard $(GFX_DIR)/$(f)_part*.4bpp))
$(SCENE_BINS): $(STAMP_DIR)/format_scenes.stamp ;
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

$(STAMP_DIR)/format_scenes.stamp: tools/format_scenes.py tools/gxda/scenes.py tools/gxda/pngio.py tools/gxda/cdata.py $(SCENES_LAYOUT) $(DATA_DIR)/scene_tables.jsonc $(SCENE_SRC)
	@mkdir -p $(STAMP_DIR)
	python3 tools/format_scenes.py
	@touch $@
$(SCENE_C): $(STAMP_DIR)/format_scenes.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

$(STAMP_DIR)/format_icon_sets.stamp: tools/format_icon_sets.py tools/export_icons.py $(DATA_DIR)/icon_sets.jsonc $(ICON_BINS)
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)/c_src
	python3 tools/format_icon_sets.py
	@touch $@
$(ICON_SETS_C): $(STAMP_DIR)/format_icon_sets.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }
C_S_FILES += $(ICON_SETS_S)

# UI/sprite tile sheets: one PNG per palette
# (src/data/ui_gfx.jsonc, tools/export_ui_gfx.py).
UI_ART := $(shell python3 -c 'import sys; sys.path.insert(0, "tools"); from gxda import ui_gfx; print(" ".join(ui_gfx.art_names()))')
UI_ASSETS := $(foreach a,$(UI_ART),$(PNG_DIR)/$(a).png)
UI_BINS := $(foreach a,$(UI_ART),$(GFX_DIR)/$(a).8bpp $(GFX_DIR)/$(a).gbapal)
UI_LAYOUTS := $(foreach a,$(shell python3 -c 'import sys; sys.path.insert(0, "tools"); from gxda import ui_gfx; print(" ".join(ui_gfx.layout_names()))'),$(PNG_DIR)/$(a).sprites $(PNG_DIR)/$(a).anim)

$(STAMP_DIR)/export_ui_gfx.stamp: tools/export_ui_gfx.py tools/gxda/ui_gfx.py tools/gxda/sprites.py $(DATA_DIR)/ui_gfx.jsonc $(ORIG_ROM)
	@mkdir -p $(STAMP_DIR)
	python3 tools/export_ui_gfx.py
	@touch $@

$(UI_ASSETS) $(UI_LAYOUTS): $(STAMP_DIR)/export_ui_gfx.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

$(GFX_DIR)/ui/%.8bpp $(GFX_DIR)/ui/%.gbapal &: $(PNG_DIR)/ui/%.png tools/pngtobin
	python3 tools/pngpad.py "$<" "$(GFX_DIR)/ui/$*.png" --ui-gfx ui/$*
	tools/pngtobin "$(GFX_DIR)/ui/$*.png" 8 0 "$(GFX_DIR)/ui/$*"

$(GFX_DIR)/sprites/%.8bpp $(GFX_DIR)/sprites/%.gbapal &: $(PNG_DIR)/sprites/%.png tools/pngtobin
	python3 tools/pngpad.py "$<" "$(GFX_DIR)/sprites/$*.png" --ui-gfx sprites/$*
	tools/pngtobin "$(GFX_DIR)/sprites/$*.png" 8 0 "$(GFX_DIR)/sprites/$*"

$(GFX_DIR)/fx/%.8bpp $(GFX_DIR)/fx/%.gbapal &: $(PNG_DIR)/fx/%.png tools/pngtobin
	python3 tools/pngpad.py "$<" "$(GFX_DIR)/fx/$*.png" --ui-gfx fx/$*
	tools/pngtobin "$(GFX_DIR)/fx/$*.png" 8 0 "$(GFX_DIR)/fx/$*"

UI_OBJECTS := $(shell python3 -c 'import sys; sys.path.insert(0, "tools"); from gxda import ui_gfx; print(" ".join(o for _, o, _, _ in ui_gfx.ld_objects()))')
UI_C := $(addprefix $(GENERATED_ASM_DIR)/c_src/,$(patsubst c/%,%.c,$(UI_OBJECTS)))
UI_S := $(addprefix $(GENERATED_ASM_DIR)/c/,$(patsubst c/%,%.s,$(UI_OBJECTS)))
C_S_FILES += $(UI_S)
$(STAMP_DIR)/format_ui_gfx.stamp: tools/format_ui_gfx.py tools/gxda/ui_gfx.py tools/gxda/ldruns.py tools/gxda/sprites.py tools/gxda/cdata.py $(DATA_DIR)/ui_gfx.jsonc $(UI_BINS) $(UI_LAYOUTS)
	@mkdir -p $(STAMP_DIR)
	python3 tools/format_ui_gfx.py
	@touch $@
$(UI_C): $(STAMP_DIR)/format_ui_gfx.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

# Duel cut-ins: 8bpp sheet PNG + darkFunction layouts per character
# (tools/export_cutins.py, tools/gxda/cutins.py; names from characters.json).
CUTIN_STEMS := $(shell python3 -c 'import sys; sys.path.insert(0, "tools"); from gxda import cutins; print(" ".join(c["stem"] for c in cutins.load()))')
CUTIN_SRC := $(foreach c,$(CUTIN_STEMS),$(PNG_DIR)/cutins/$(c).png $(foreach k,0 1,$(PNG_DIR)/cutins/$(c)_$(k).sprites $(PNG_DIR)/cutins/$(c)_$(k).anim))
CUTIN_BINS := $(foreach c,$(CUTIN_STEMS),$(GFX_DIR)/cutins/$(c).8bpp $(GFX_DIR)/cutins/$(c).gbapal)

$(STAMP_DIR)/export_cutins.stamp: tools/export_cutins.py tools/gxda/cutins.py tools/gxda/sprites.py $(CHARACTERS_JSON) $(ORIG_ROM)
	@mkdir -p $(STAMP_DIR)
	python3 tools/export_cutins.py
	@touch $@

$(CUTIN_SRC): $(STAMP_DIR)/export_cutins.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

$(GFX_DIR)/cutins/%.8bpp $(GFX_DIR)/cutins/%.gbapal &: $(PNG_DIR)/cutins/%.png tools/pngtobin tools/pngpad.py
	python3 tools/pngpad.py "$<" "$(GFX_DIR)/cutins/$*.png"
	tools/pngtobin "$(GFX_DIR)/cutins/$*.png" 8 128 "$(GFX_DIR)/cutins/$*"

$(STAMP_DIR)/format_cutins.stamp: tools/format_cutins.py tools/gxda/cutins.py tools/gxda/sprites.py tools/gxda/cdata.py $(CHARACTERS_JSON) $(CUTIN_SRC) $(CUTIN_BINS)
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)/c_src
	python3 tools/format_cutins.py
	@touch $@
$(GENERATED_ASM_DIR)/c_src/cutins.c: $(STAMP_DIR)/format_cutins.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }
C_S_FILES += $(GENERATED_ASM_DIR)/c/cutins.s

# Character dialog sprites: 8bpp body+face images, palette swatches and
# darkFunction layouts (tools/export_dialog_sprites.py, tools/gxda/dialog_sprites.py).
DIALOG_IMAGES := $(shell python3 -c 'import sys; sys.path.insert(0, "tools"); from gxda import dialog_sprites as p; d = p.load(); print(" ".join([i["stem"] for i in p.images(d)] + ["palettes/" + n for n in d["pal_names"].values()]))')
DIALOG_LAYOUTS := $(shell python3 -c 'import sys; sys.path.insert(0, "tools"); from gxda import dialog_sprites as p; print(" ".join(l["stem"] for l in p.layout_files(p.load())))')
DIALOG_SRC := $(foreach i,$(DIALOG_IMAGES),$(PNG_DIR)/dialog_sprites/$(i).png) \
           $(foreach l,$(DIALOG_LAYOUTS),$(PNG_DIR)/dialog_sprites/$(l).sprites $(PNG_DIR)/dialog_sprites/$(l).anim)
DIALOG_BINS := $(foreach i,$(DIALOG_IMAGES),$(GFX_DIR)/dialog_sprites/$(i).8bpp $(GFX_DIR)/dialog_sprites/$(i).gbapal)

$(STAMP_DIR)/export_dialog_sprites.stamp: tools/export_dialog_sprites.py tools/gxda/dialog_sprites.py tools/gxda/sprites.py $(CHARACTERS_JSON) $(ORIG_ROM)
	@mkdir -p $(STAMP_DIR)
	python3 tools/export_dialog_sprites.py
	@touch $@

$(DIALOG_SRC): $(STAMP_DIR)/export_dialog_sprites.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

$(GFX_DIR)/dialog_sprites/%.8bpp $(GFX_DIR)/dialog_sprites/%.gbapal &: $(PNG_DIR)/dialog_sprites/%.png tools/pngtobin tools/pngpad.py
	@mkdir -p $(@D)
	python3 tools/pngpad.py "$<" "$(GFX_DIR)/dialog_sprites/$*.png"
	tools/pngtobin "$(GFX_DIR)/dialog_sprites/$*.png" 8 112 "$(GFX_DIR)/dialog_sprites/$*"

$(STAMP_DIR)/format_dialog_sprites.stamp: tools/format_dialog_sprites.py tools/gxda/dialog_sprites.py tools/gxda/sprites.py tools/gxda/cdata.py $(CHARACTERS_JSON) $(DIALOG_SRC) $(DIALOG_BINS)
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)/c_src
	python3 tools/format_dialog_sprites.py
	@touch $@
$(GENERATED_ASM_DIR)/c_src/dialog_sprites.c: $(STAMP_DIR)/format_dialog_sprites.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }
C_S_FILES += $(GENERATED_ASM_DIR)/c/dialog_sprites.s

# Shopkeeper art (src/data/shop.json "shopkeepers"): body + face sheet
# per shopkeeper (tools/export_shopkeepers.py, tools/format_shopkeepers.py).
ifneq ($(wildcard $(SHOP_JSON)),)
SHOPKEEPERS := $(shell python3 -c 'import sys; sys.path.insert(0, "tools"); from gxda import shop; print(" ".join(k["key"] for k in shop.shopkeepers()))')
endif
SHOPKEEPER_SRC := $(foreach k,$(SHOPKEEPERS),$(PNG_DIR)/shopkeepers/$(k).png $(PNG_DIR)/shopkeepers/$(k).json)

$(STAMP_DIR)/export_shopkeepers.stamp: tools/export_shopkeepers.py tools/gxda/scenes.py $(SHOP_JSON) $(ORIG_ROM)
	@mkdir -p $(STAMP_DIR)
	python3 tools/export_shopkeepers.py
	@touch $@

$(SHOPKEEPER_SRC): $(STAMP_DIR)/export_shopkeepers.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

SHOPKEEPER_C := $(foreach k,$(SHOPKEEPERS),$(GENERATED_ASM_DIR)/c_src/shopkeepers/$(k).c)
SHOPKEEPER_S := $(foreach k,$(SHOPKEEPERS),$(GENERATED_ASM_DIR)/c/shopkeepers/$(k).s)
C_S_FILES += $(SHOPKEEPER_S)
$(STAMP_DIR)/format_shopkeepers.stamp: tools/format_shopkeepers.py tools/format_scenes.py tools/gxda/scenes.py tools/gxda/cdata.py $(SHOP_JSON) $(SHOPKEEPER_SRC)
	@mkdir -p $(STAMP_DIR)
	python3 tools/format_shopkeepers.py
	@touch $@
$(SHOPKEEPER_C): $(STAMP_DIR)/format_shopkeepers.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

# Committed semantic/rule/config JSON datasets plus the text-bearing ones
# still extracted from the ROM.  Every formatter reads src/data/<name>.json;
# only the extracted ones have an exporter rule on the build path.
JSON_DATASETS := calendar credits debug_menu tokens keyboard demo_duels exam field_positions field_grid pda_points island_areas lessons field_stamps pda_mails sfx_direct duels deck_edit_boxes help_texts tutorial npc_schedules
COMMITTED_JSON_DATASETS := student_ranking room_menus rank_texts calendar keyboard tokens field_positions field_grid pda_points island_areas lessons field_stamps pda_mails sfx_direct duels deck_edit_boxes tutorial npc_schedules
EXTRACTED_JSON_DATASETS := credits debug_menu demo_duels exam help_texts
DATASET_STAMPS := $(JSON_DATASETS:%=$(STAMP_DIR)/format_%.stamp)
DATASET_DIRS_tokens := $(PNG_DIR)/cards/tokens $(PNG_DIR)/card_thumbs/tokens
$(foreach d,$(JSON_DATASETS),$(eval $(STAMP_DIR)/format_$(d).stamp: $(wildcard tools/gxda/$(d).py $(DATA_DIR)/regions/jp/$(d).json) \
  $(if $(DATASET_DIRS_$(d)),$(if $(shell find $(DATASET_DIRS_$(d)) -newer $(STAMP_DIR)/format_$(d).stamp 2>/dev/null | head -1),FORCE))))
# Datasets with a JP copy of their own: it is extracted when the JP ROM is added later, too.
JP_DATASETS := credits demo_duels exam help_texts
$(JP_DATASETS:%=$(STAMP_DIR)/format_%.stamp): tools/gxda/regiondata.py
$(foreach d,$(if $(filter-out jp,$(BASE_REGION)),$(if $(wildcard $(ROM_jp)),$(JP_DATASETS))),$(if $(wildcard $(DATA_DIR)/regions/jp/$(d).json),,$(eval $(STAMP_DIR)/format_$(d).stamp: FORCE)))
$(STAMP_DIR)/format_demo_duels.stamp: $(CHARACTERS_JSON) $(CARD_JSON) tools/gxda/events.py
$(STAMP_DIR)/format_exam.stamp: $(CARD_JSON) tools/gxda/events.py tools/gxda/strtab.py tools/gxda/cdata.py tools/gxda/textcodec.py
$(EXAM_QUESTIONS_C): $(STAMP_DIR)/format_exam.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }
TUTORIAL_C := $(GENERATED_ASM_DIR)/c_src/tutorial.c
TUTORIAL_S := $(GENERATED_ASM_DIR)/c/tutorial.s
C_S_FILES += $(TUTORIAL_S)
$(TUTORIAL_C): $(STAMP_DIR)/format_tutorial.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }
SCENE_PALETTE_NAMES := $(shell python3 -c 'import sys; sys.path.insert(0, "tools"); import scene_palette_steps as s; print(" ".join(s.registry()))')
SCENE_PALETTE_C := $(foreach n,$(SCENE_PALETTE_NAMES),$(GENERATED_ASM_DIR)/c_src/$(n).c)
SCENE_PALETTE_S := $(foreach n,$(SCENE_PALETTE_NAMES),$(GENERATED_ASM_DIR)/c/$(n).s)
C_S_FILES += $(SCENE_PALETTE_S)
$(SCENE_PALETTE_C): $(STAMP_DIR)/scene_palette_steps.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

$(STAMP_DIR)/format_island_areas.stamp: $(DATA_DIR)/locations.jsonc tools/gxda/locations.py
$(STAMP_DIR)/format_duels.stamp: $(CHARACTERS_JSON) tools/gxda/duels.py tools/gxda/events.py
$(STAMP_DIR)/format_lessons.stamp: $(DATA_DIR)/lesson_titles.json tools/gxda/cdata.py
FORCE:

# Per-card rule tables: properties in card.json + cut_cards.json
# (tools/gxda/card_tables.py; fusions, rituals, upkeep, stat text, same-name groups).
$(STAMP_DIR)/format_pda_mails.stamp: $(STAMP_DIR)/format_text_pool.stamp
# C enums of the event-script id spaces (rooms, periods, characters, packs, music, sounds):
# tools/format_enums.py, from the registries gxda.events.enums() reads; each header is
# rewritten only when it changes. card_ids.h (enum CardId) comes with the card tables.
ENUM_HEADERS := $(addprefix $(GENERATED_ASM_DIR)/include/,rooms.h characters.h event_ids.h packs.h schedule.h flags.h counters.h duels.h audio_ids.h) $(PACKS_INC)
# extern declarations of the str_ text labels with each string's text, one header per source
# (include/strings/<source>.h; tools/format_string_header.py)
STRING_SOURCES := $(shell grep -rlE '^str_' $(ASM_DIR)/data 2>/dev/null)
STRING_JSON_SOURCES := $(wildcard $(DATA_DIR)/strings/*.json) $(DATA_DIR)/debug_strings.json $(DATA_DIR)/duelist_names.json $(wildcard $(DATA_DIR)/misc/*.json)
STRING_HEADERS := $(patsubst %.S,$(GENERATED_ASM_DIR)/include/strings/%.h,$(notdir $(STRING_SOURCES))) \
                  $(GENERATED_ASM_DIR)/include/strings/system_string.h \
                  $(GENERATED_ASM_DIR)/include/strings/debug_strings.h \
                  $(GENERATED_ASM_DIR)/include/strings/duelist_names.h \
                  $(GENERATED_ASM_DIR)/include/strings/str_licensed_by_nintendo.h
# and the named texts of the text pool, written by its own generator (tools/format_text_pool.py)
TEXT_POOL_H := $(GENERATED_ASM_DIR)/include/strings/text_pool.h
# the system strings' offsets are read from system_string.c, so its included fragments come first
$(STAMP_DIR)/string_headers.stamp: tools/format_string_header.py $(STRING_SOURCES) $(STRING_JSON_SOURCES) $(STAMP_DIR)/format_system_strings.stamp \
                                   $(TYPES_C) $(ROSTER_FILES) $(addprefix $(STAMP_DIR)/,$(addsuffix .stamp,format_calendar format_credits format_demo_duels format_help_texts))
	@mkdir -p $(STAMP_DIR)
	python3 tools/format_string_header.py
	@touch $@
$(STRING_HEADERS): $(STAMP_DIR)/string_headers.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }
$(STAMP_DIR)/format_system_strings.stamp: tools/format_system_strings.py tools/gxda/cdata.py tools/gxda/textcodec.py tools/gxda/paths.py $(STRING_JSON_SOURCES)
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)/c_src/data/text
	python3 tools/format_system_strings.py
	@touch $@
$(SYSTEM_STRING_C): $(STAMP_DIR)/format_system_strings.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }
EVENT_TEXT_C := $(GENERATED_ASM_DIR)/c_src/data/rom/event_text.c
$(EVENT_TEXT_C): $(STAMP_DIR)/format_text_pool.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }
DUELIST_NAMES_C := $(GENERATED_ASM_DIR)/c_src/data/text/duelist_names.c
DUELIST_NAMES_S := $(GENERATED_ASM_DIR)/c/data/text/duelist_names.s
DEBUG_STRINGS_C := $(GENERATED_ASM_DIR)/c_src/data/text/debug_strings.c
DEBUG_STRINGS_S := $(GENERATED_ASM_DIR)/c/data/text/debug_strings.s
$(STAMP_DIR)/format_debug_strings.stamp: tools/format_debug_strings.py tools/gxda/cdata.py tools/format_event_tables.py tools/format_room_menus.py tools/format_rank_texts.py tools/format_student_ranking.py tools/format_npc_schedules.py tools/gxda/jsonc.py tools/gxda/events.py $(DATA_DIR)/debug_strings.json $(DATA_DIR)/event_opcodes.jsonc $(DATA_DIR)/room_menus.json $(DATA_DIR)/rank_texts.json $(DATA_DIR)/student_ranking.json $(DATA_DIR)/npc_schedules.json $(CARD_JSON) $(CHARACTERS_JSON)
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)/c_src/data/text
	python3 tools/format_debug_strings.py
	@touch $@
$(DEBUG_STRINGS_C): $(STAMP_DIR)/format_debug_strings.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }
$(STAMP_DIR)/format_duelist_names.stamp: tools/format_duelist_names.py tools/format_debug_menu.py tools/gxda/cdata.py tools/gxda/textcodec.py $(DATA_DIR)/duelist_names.json $(DATA_DIR)/debug_menu.json
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)/c_src/data/text
	python3 tools/format_duelist_names.py
	@touch $@
$(DUELIST_NAMES_C): $(STAMP_DIR)/format_duelist_names.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }
CARD_IDS_H := $(GENERATED_ASM_DIR)/include/card_ids.h
# Pattern-rule prerequisites expand at parse time, before these header lists
# are defined, so attach them explicitly here (fresh-clone C builds).
$(C_S_FILES): | $(TYPES_H) $(ENUM_HEADERS) $(CARD_IDS_H) $(STRING_HEADERS) $(TEXT_POOL_H)
# the struct headers include them for their enum-typed fields
$(STAMP_DIR)/struct_offsets.stamp: | $(ENUM_HEADERS) $(CARD_IDS_H)
$(STAMP_DIR)/format_enums.stamp: tools/format_enums.py tools/gxda/events.py tools/gxda/duels.py tools/gxda/story_decks.py $(DATA_DIR)/duels.json $(STORY_DECKS_YDK) $(CHARACTERS_JSON) $(SHOP_PACKS) $(CARD_JSON) \
                                 $(DATA_DIR)/locations.jsonc $(DATA_DIR)/event_opcodes.jsonc $(DATA_DIR)/event_names.jsonc $(DATA_DIR)/flags.jsonc $(DATA_DIR)/sfx_direct.json tools/gxda/songs.py $(MUSIC_MIDIS) $(DATA_DIR)/strings/05_rank_system.json
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)/include
	python3 tools/format_enums.py
	@touch $@
$(ENUM_HEADERS): $(STAMP_DIR)/format_enums.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }
$(CARD_IDS_H): $(STAMP_DIR)/card_tables.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

$(STAMP_DIR)/card_tables.stamp: tools/format_card_tables.py tools/gxda/card_tables.py tools/gxda/archetypes.py tools/gxda/events.py $(DATA_DIR)/archetypes.jsonc $(CARD_JSON) $(wildcard $(DATA_DIR)/cut_cards.json)
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	python3 tools/format_card_tables.py
	@touch $@

# Card trait/subtype predicate case lists (tools/format_card_traits.py): generated
# macro fragments under tmp/generated/include/card_predicates/ from card.json.
$(STAMP_DIR)/format_card_traits.stamp: tools/format_card_traits.py tools/gxda/card_tables.py tools/gxda/archetypes.py $(DATA_DIR)/archetypes.jsonc tools/gxda/rom_predicates.py $(CARD_JSON) $(wildcard $(DATA_DIR)/cut_cards.json)
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)/include
	python3 tools/format_card_traits.py
	@touch $@

# Card category property macros and generated category monster predicates
# (tools/format_card_categories.py) from src/data/card_category_properties.jsonc.
$(STAMP_DIR)/format_card_categories.stamp: tools/format_card_categories.py tools/gxda/types.py tools/gxda/jsonc.py $(DATA_DIR)/card_category_properties.jsonc $(TYPES_CSVS)
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)/include/card_categories
	python3 tools/format_card_categories.py
	@touch $@

# Starter decks (tools/export_starter_decks.py): committed .ydk files under
# src/data/decks/starter (`make export-starter-decks` resets to vanilla).
$(STAMP_DIR)/starter_decks.stamp: tools/format_starter_decks.py $(CARD_JSON) $(DATA_DIR)/decks/starter/fire.ydk $(wildcard $(DATA_DIR)/decks/starter/*.ydk)
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	python3 tools/format_starter_decks.py
	@touch $@

$(GENERATED_ASM_DIR)/c_src/debug_font.c $(GENERATED_ASM_DIR)/c_src/stat_font.c &: tools/font_1bpp.py tools/gxda/cdata.py $(wildcard $(PNG_DIR)/font/debug8.png $(PNG_DIR)/font/stat8.png)
	@mkdir -p $(@D)
	python3 $< format
C_S_FILES += $(GENERATED_ASM_DIR)/c/debug_font.s $(GENERATED_ASM_DIR)/c/stat_font.s

# Generated data C sources whose names differ from their stamp.
$(GENERATED_ASM_DIR)/c_src/help_texts_table.c: $(STAMP_DIR)/format_help_texts.stamp
$(GENERATED_ASM_DIR)/include/mail_rules.h: $(STAMP_DIR)/format_pda_mails.stamp
$(GENERATED_ASM_DIR)/c_src/calendar_tables.c $(GENERATED_ASM_DIR)/include/yearly_events.h: $(STAMP_DIR)/format_calendar.stamp
$(GENERATED_ASM_DIR)/c_src/credits_tables.c: $(STAMP_DIR)/format_credits.stamp
$(GENERATED_ASM_DIR)/c_src/demo_duels_tables.c: $(STAMP_DIR)/format_demo_duels.stamp
$(GENERATED_ASM_DIR)/c_src/debug_menu_tables.c: $(STAMP_DIR)/format_debug_menu.stamp
$(GENERATED_ASM_DIR)/c_src/starter_decks.c $(GENERATED_ASM_DIR)/c_src/starter_deck_table.c: $(STAMP_DIR)/starter_decks.stamp

$(GENERATED_ASM_DIR)/c_src/math_tables.c $(GENERATED_ASM_DIR)/c_src/toupper_table.c $(GENERATED_ASM_DIR)/c_src/mask_bit_lists.c &: tools/format_math_tables.py tools/gxda/asmout.py tools/gxda/cdata.py
	@mkdir -p $(@D)
	python3 $<

$(GENERATED_ASM_DIR)/c_src/sound_tables.c: tools/format_sound_tables.py tools/gxda/songs.py $(MUSIC_MIDIS) $(DATA_DIR)/sfx_direct.json tools/gxda/asmout.py tools/gxda/cdata.py $(wildcard $(DATA_DIR)/wave_shapes.json) $(wildcard $(DATA_DIR)/pan_gains.json)
	@mkdir -p $(@D)
	python3 $<
C_S_FILES += $(GENERATED_ASM_DIR)/c/sound_tables.s

# Location backgrounds: src/png/location_backgrounds/ (names contain spaces,
# so a change there forces the format step).
LOCATION_BACKGROUNDS_OBJ := $(GENERATED_ASM_DIR)/obj/location_backgrounds.o
$(LOCATION_BACKGROUNDS_OBJ): $(STAMP_DIR)/location_backgrounds.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }
$(STAMP_DIR)/location_backgrounds.stamp: tools/format_location_backgrounds.py tools/export_location_backgrounds.py tools/gxda/location_bgs.py tools/gxda/scenes.py tools/gxda/elfobj.py $(if $(shell find $(PNG_DIR)/location_backgrounds -newer $(STAMP_DIR)/location_backgrounds.stamp 2>/dev/null | head -1),FORCE)
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	python3 tools/format_location_backgrounds.py
	@touch $@

$(STAMP_DIR)/island_map.stamp: tools/island_map.py tools/gxda/cdata.py $(if $(shell find $(PNG_DIR)/island_map -newer $(STAMP_DIR)/island_map.stamp 2>/dev/null | head -1),FORCE)
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	python3 tools/island_map.py format
	@touch $@

DUEL_FIELDS_C := $(GENERATED_ASM_DIR)/c_src/duel_fields.c
DUEL_FIELDS_S := $(GENERATED_ASM_DIR)/c/duel_fields.s
DUEL_FIELD_MAPS_C := $(GENERATED_ASM_DIR)/c_src/duel_field_maps.c
DUEL_FIELD_MAPS_S := $(GENERATED_ASM_DIR)/c/duel_field_maps.s
C_S_FILES += $(DUEL_FIELDS_S) $(DUEL_FIELD_MAPS_S)
$(STAMP_DIR)/duel_fields.stamp: tools/duel_fields.py tools/gxda/cdata.py $(CARD_JSON) $(if $(shell find $(PNG_DIR)/duel_fields -newer $(STAMP_DIR)/duel_fields.stamp 2>/dev/null | head -1),FORCE)
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	python3 tools/duel_fields.py format
	@touch $@
$(DUEL_FIELDS_C) $(DUEL_FIELD_MAPS_C): $(STAMP_DIR)/duel_fields.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

EXAM_UI_C := $(GENERATED_ASM_DIR)/c_src/exam_ui.c
EXAM_UI_S := $(GENERATED_ASM_DIR)/c/exam_ui.s
C_S_FILES += $(EXAM_UI_S)
$(STAMP_DIR)/exam_ui.stamp: tools/exam_ui.py tools/gxda/cdata.py $(DATA_DIR)/exam_ui.jsonc $(if $(shell find $(PNG_DIR)/exam_ui -newer $(STAMP_DIR)/exam_ui.stamp 2>/dev/null | head -1),FORCE)
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	python3 tools/exam_ui.py format
	@touch $@
$(EXAM_UI_C): $(STAMP_DIR)/exam_ui.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

# Plain tile pictures (src/data/tile_images.jsonc, tools/tile_images.py).
TILE_IMAGES := $(shell python3 -c 'import sys; sys.path.insert(0, "tools"); import tile_images; print(" ".join(tile_images.images()))' 2>/dev/null)
# Their bins are written by tile_images.py; claim them so the ui/fx/sprites
# PNG-to-bin pattern rules never try to rebuild them from src/png.
TILE_IMAGE_BINS := $(shell python3 -c 'import sys; sys.path.insert(0, "tools"); import tile_images; print(" ".join("$(GFX_DIR)/" + k + "." + str(e["bpp"]) + "bpp" for k, e in tile_images.images().items()))' 2>/dev/null)
$(TILE_IMAGE_BINS): $(STAMP_DIR)/tile_images.stamp ;
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }
TILE_OBJECTS := $(shell python3 -c 'import sys; sys.path.insert(0, "tools"); import tile_images; print(" ".join(o for _, o, _, _ in tile_images.ld_objects()))')
TILE_C := $(addprefix $(GENERATED_ASM_DIR)/c_src/,$(patsubst c/%,%.c,$(TILE_OBJECTS)))
TILE_S := $(addprefix $(GENERATED_ASM_DIR)/c/,$(patsubst c/%,%.s,$(TILE_OBJECTS)))
C_S_FILES += $(TILE_S)
$(STAMP_DIR)/tile_images.stamp: tools/tile_images.py tools/gxda/ldruns.py tools/gxda/cdata.py $(DATA_DIR)/tile_images.jsonc $(wildcard $(TILE_IMAGES:%=$(PNG_DIR)/%.png))
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	python3 tools/tile_images.py format
	@touch $@
$(TILE_C): $(STAMP_DIR)/tile_images.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

# Character PDA face-sheet indices (tools/format_character_pda_icons.py) from
# characters.json "pda_icon".
$(STAMP_DIR)/format_character_pda_icons.stamp: tools/format_character_pda_icons.py tools/gxda/paths.py $(CHARACTERS_JSON)
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)/include
	python3 tools/format_character_pda_icons.py
	@touch $@

# GetEffectEventName case list (tools/format_effect_event_names.py) from
# src/data/effect_event_names.json.
$(STAMP_DIR)/format_effect_event_names.stamp: tools/format_effect_event_names.py tools/gxda/paths.py $(DATA_DIR)/effect_event_names.json
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)/include
	python3 tools/format_effect_event_names.py
	@touch $@

# Deck-screen records (tools/format_deck_screens.py)
# from src/data/deck_screens.json.
$(GENERATED_ASM_DIR)/c_src/data/rom/deck_screen_records.c: $(DATA_DIR)/deck_screens.json tools/format_deck_screens.py
$(GENERATED_ASM_DIR)/c_src/data/rom/lesson_titles.c: $(DATA_DIR)/lesson_titles.json tools/format_lessons.py

# Event scripts: src/data/events/*.evt (tools/export_events.py), compiled by
# tools/format_events.py; opcode names in src/data/event_opcodes.jsonc.
MUSIC_C := $(GENERATED_ASM_DIR)/c_src/music.c
MUSIC_S := $(GENERATED_ASM_DIR)/c/music.s
C_S_FILES += $(MUSIC_S)
$(MUSIC_C): $(STAMP_DIR)/format_music.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

EVENTS_C := $(GENERATED_ASM_DIR)/c_src/events.c
EVENTS_S := $(GENERATED_ASM_DIR)/c/events.s
C_S_FILES += $(EVENTS_S)
$(EVENTS_C): $(STAMP_DIR)/format_events.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

$(GENERATED_ASM_DIR)/c_src/tokens_jp.c $(GENERATED_ASM_DIR)/c_src/tokens.c $(GENERATED_ASM_DIR)/c_src/token_thumbs.c: $(STAMP_DIR)/format_tokens.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

EVENT_DEPS := tools/export_events.py $(addprefix tools/gxda/,events.py eventfile.py eventlib.py eventcheck.py eventids.py eventtext.py duels.py rom.py textpool.py) \
              $(addprefix $(DATA_DIR)/,event_opcodes.jsonc event_ids.jsonc event_labels.jsonc event_names.jsonc sfx_direct.json flags.jsonc duels.json locations.jsonc text_pool.jsonc pda_mails.json strings/05_rank_system.json) \
              $(MUSIC_MIDIS) $(CHARACTERS_JSON) $(CARD_JSON) $(SHOP_PACKS) $(BASE_ROM) $(wildcard $(DATA_DIR)/events/*.evt $(DATA_DIR)/events/$(BASE_REGION)/*.evt)
$(STAMP_DIR)/format_events.stamp: tools/format_events.py $(EVENT_DEPS)
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	python3 tools/format_events.py
	@touch $@

# Text pool (gxda/textpool.py): event texts from the .evt files, the id runs of
# src/data/text_pool.jsonc (location titles, duel replies), the rest from src/data/text_pool.json.
TEXT_POOL_DEPS := tools/format_text_pool.py tools/format_string_header.py tools/export_text_pool.py tools/format_location_titles.py tools/format_characters.py tools/gxda/locations.py tools/gxda/cdata.py $(EVENT_DEPS)
$(STAMP_DIR)/format_text_pool.stamp: $(TEXT_POOL_DEPS) $(wildcard $(DATA_DIR)/text_pool.json)
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	python3 tools/format_text_pool.py
	@touch $@
$(TEXT_POOL_H): $(STAMP_DIR)/format_text_pool.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

# Songs: lossless MIDI files src/audio/music/<name>.mid (export_sound.py midi),
# compiled back by tools/format_music.py (gxda/songs.py).
$(STAMP_DIR)/format_music.stamp: tools/format_music.py tools/gxda/songs.py tools/gxda/music.py $(MUSIC_MIDIS)
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	python3 tools/format_music.py
	@touch $@

# Background screens (src/data/bg_screens.jsonc, tools/bg_screens.py).
BG_SCREEN_DIRS := $(PNG_DIR)/ui/title $(PNG_DIR)/ui/bg $(PNG_DIR)/fx/final_countdown $(PNG_DIR)/ui/duel/duel_hud.json
BG_OBJECTS := $(shell python3 -c 'import sys; sys.path.insert(0, "tools"); import bg_screens; print(" ".join(o for _, o, _, _ in bg_screens.ld_objects()))')
BG_C := $(addprefix $(GENERATED_ASM_DIR)/c_src/,$(patsubst c/%,%.c,$(BG_OBJECTS)))
BG_S := $(addprefix $(GENERATED_ASM_DIR)/c/,$(patsubst c/%,%.s,$(BG_OBJECTS)))
C_S_FILES += $(BG_S)
$(STAMP_DIR)/bg_screens.stamp: tools/bg_screens.py tools/gxda/ldruns.py tools/gxda/cdata.py $(DATA_DIR)/bg_screens.jsonc $(if $(shell find $(BG_SCREEN_DIRS) -newer $(STAMP_DIR)/bg_screens.stamp 2>/dev/null | head -1),FORCE)
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	python3 tools/bg_screens.py format
	@touch $@
$(BG_C): $(STAMP_DIR)/bg_screens.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

# Scene palette animation steps (tools/scene_palette_steps.py).
$(STAMP_DIR)/scene_palette_steps.stamp: tools/scene_palette_steps.py tools/gxda/cdata.py $(DATA_DIR)/scene_palette_steps.jsonc $(wildcard $(PNG_DIR)/*/*_steps_*.* $(PNG_DIR)/*/*/*_palettes.*)
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	python3 tools/scene_palette_steps.py format
	@touch $@

# Boot screens (tools/boot_screens.py): src/png/boot/<n>.png.
BOOT_SCREENS_C := $(GENERATED_ASM_DIR)/c_src/boot_screens.c
BOOT_SCREENS_S := $(GENERATED_ASM_DIR)/c/boot_screens.s
C_S_FILES += $(BOOT_SCREENS_S)
$(STAMP_DIR)/boot_screens.stamp: tools/boot_screens.py tools/gxda/cdata.py $(DATA_DIR)/boot_screens.jsonc $(if $(shell find $(PNG_DIR)/boot -newer $(STAMP_DIR)/boot_screens.stamp 2>/dev/null | head -1),FORCE)
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	python3 tools/boot_screens.py format
	@touch $@
$(BOOT_SCREENS_C): $(STAMP_DIR)/boot_screens.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

$(EXTRACTED_JSON_DATASETS:%=$(DATA_DIR)/%.json): $(DATA_DIR)/%.json: | tools/export_%.py
	python3 tools/export_$*.py

$(DATASET_STAMPS): $(STAMP_DIR)/format_%.stamp: tools/format_%.py $(DATA_DIR)/%.json tools/gxda/strtab.py tools/gxda/cdata.py tools/gxda/textcodec.py tools/gxda/asmout.py
	@mkdir -p $(STAMP_DIR) $(GENERATED_ASM_DIR)
	python3 tools/format_$*.py
	@touch $@

# Dialogue fonts: committed code list JSON (src/data/font_codes.json) +
# extracted glyph-sheet PNGs (tools/export_font.py).
FONT_C := $(GENERATED_ASM_DIR)/c_src/font.c
FONT_DESC_C := $(GENERATED_ASM_DIR)/c_src/font_descriptors.c
FONT_S := $(GENERATED_ASM_DIR)/c/font.s
FONT_DESC_S := $(GENERATED_ASM_DIR)/c/font_descriptors.s
C_S_FILES += $(FONT_S) $(FONT_DESC_S)
FONT_CODES := $(DATA_DIR)/font_codes.json
FONT_PNGS := $(addprefix $(PNG_DIR)/font/,font10.png font12.png half10.png half12.png)
FONT_SRC := $(FONT_CODES) $(FONT_PNGS)

$(STAMP_DIR)/export_font.stamp: tools/export_font.py tools/gxda/font.py $(ORIG_ROM)
	@mkdir -p $(STAMP_DIR)
	python3 tools/export_font.py
	@touch $@

$(FONT_PNGS): $(STAMP_DIR)/export_font.stamp
	@test -f $@ || { rm -f $<; $(MAKE) $(MAKEFLAGS) $<; }

$(FONT_C) $(FONT_DESC_C) &: tools/format_font.py tools/gxda/font.py tools/gxda/textcodec.py tools/gxda/cdata.py tools/gxda/asmout.py $(FONT_SRC)
	@mkdir -p $(@D)
	python3 tools/format_font.py

# Empty generated C source for const_symbols.o (kept for const.inc/struct_offset equates in the ELF).
CONST_SYMBOLS_C := $(GENERATED_ASM_DIR)/c_src/const_symbols.c
CONST_SYMBOLS_S := $(GENERATED_ASM_DIR)/c/const_symbols.s
$(CONST_SYMBOLS_C):
	@mkdir -p $(@D)
	printf '/* Generated by build -- empty const-symbol carrier */\n' > $@
C_S_FILES += $(CONST_SYMBOLS_S)

# Everything a ROM object may include (generated sources, derived bins, preprocessed
# sources); each object also records what it really included (as --MD).
ROM_PREREQS = $(ASM_FILES) $(PREPROCESSED_ASM_FILES) $(PREPROCESSED_ASM_SYM) $(BIN_FILES) $(CARD_NAMES_S) $(CARD_NAMES_JP_S) $(CARD_DESCS_S) $(CARD_STATS_S) $(CARD_ORDINALS_S) $(CARD_PASSWORD_KEYS_S) $(CARD_SORT_RANK_S) $(CARD_ART_BIN) $(SHOP_STRINGS_S) $(SHOP_OFFSETS_C) $(PACK_DATA_C) $(ROSTER_FILES) $(DECKS_S) $(DECKS_STORY_S) $(DECKS_STORY2_S) $(AI_GROUPS_PRE_S) $(AI_GROUPS_POST_S) $(SNIPPET_S_FILES) $(ICON_ASSETS) $(ICON_BINS) $(CARD_ART_BINS) $(PACK_ART_BINS) $(PACK_ART_C) $(LOC_BINS) $(LOC_THUMBS_S) $(LOCATION_TITLE_S) $(DUELIST_BINS) $(DUELIST_ART_S) $(SOUND_ARCHIVE_S) $(SOUND_DIRECT_S) $(TYPES_S) $(TYPES_C) $(TYPES_INC) $(PACKS_INC) $(STRUCT_OFFSETS_INC) $(FONT_S) $(FONT_DESC_S) $(ICON_SETS_C) $(STAMP_DIR)/format_ui_gfx.stamp $(STAMP_DIR)/format_cutins.stamp $(STAMP_DIR)/format_dialog_sprites.stamp $(STAMP_DIR)/format_shopkeepers.stamp $(STAMP_DIR)/format_scenes.stamp $(DATASET_STAMPS) $(SYSTEM_STRING_S) $(STAMP_DIR)/format_system_strings.stamp $(STAMP_DIR)/boot_screens.stamp $(STAMP_DIR)/location_backgrounds.stamp $(STAMP_DIR)/island_map.stamp $(STAMP_DIR)/duel_fields.stamp $(STAMP_DIR)/exam_ui.stamp $(STAMP_DIR)/tile_images.stamp $(STAMP_DIR)/format_events.stamp $(STAMP_DIR)/format_text_pool.stamp $(STAMP_DIR)/format_music.stamp $(STAMP_DIR)/bg_screens.stamp $(STAMP_DIR)/scene_palette_steps.stamp $(STAMP_DIR)/starter_decks.stamp $(STAMP_DIR)/card_tables.stamp $(GENERATED_ASM_DIR)/c/debug_font.s $(GENERATED_ASM_DIR)/c/stat_font.s $(GENERATED_ASM_DIR)/c/math_tables.s $(GENERATED_ASM_DIR)/c/toupper_table.s $(GENERATED_ASM_DIR)/c/mask_bit_lists.s $(GENERATED_ASM_DIR)/c/sound_tables.s

# The ROM is the objects src/linker.ld lists, in that order: tmp/obj/<path>.o is
# assembled from src/asm/<path>.S (preprocessed), tmp/generated/<path>.S or, for C,
# tmp/generated/c/<path>.s, through a wrapper that marks the functions of src/asm/func as such
# (so that their address in a C table gets its Thumb bit), adds const.inc, the .rom section and
# Thumb state (a source changes state itself where it needs to).  Every label an object
# defines is made global so the others can refer to it.
# The generated run fragments (gxda.ldruns) are written by their generators' stamps.
ROM_LD := $(LINKER_SCRIPT) $(wildcard src/ld/*.ld) $(wildcard tmp/generated/ld/*.ld tmp/generated/ld/*/*.ld)
ROM_OBJS := $(shell python3 -c 'import sys; sys.path.insert(0, "tools"); from gxda import paths; print(" ".join(paths.rom_object_paths()))')
ROM_AS_FLAGS := --no-pad-sections -march=armv4t -mcpu=arm7tdmi -mthumb -I $(SRC_DIR) -I $(BIN_DIR) -I $(DATA_DIR)/bin -I $(GFX_DIR) -I $(PREPROCESSED_ASM_DIR) -I $(GENERATED_ASM_DIR)

# Assembles $@ from the source $(1), with the extra assembler flags $(2).
define ASSEMBLE_OBJECT
	@mkdir -p $(@D)
	@# the struct offset files the source names (<Struct>_<field>); const_symbols keeps them all
	@inc=; src='$(filter %.S,$(1))'; \
	if [ "$*" = const_symbols ] || [ "$*" = c/const_symbols ]; then inc='.include "struct_offsets.inc"\n'; \
	elif [ -n "$$src" ]; then for s in $$(grep -ohE '\b[A-Z][A-Za-z0-9]*_' "$$src" | sort -u); do \
		[ -f $(GENERATED_ASM_DIR)/struct_offsets/$${s%_}.inc ] && inc="$$inc.include \"struct_offsets/$${s%_}.inc\"\n"; done; fi; \
	types=$$(case "$*" in func/*) grep -ohE '^[A-Z][A-Za-z0-9_]*:' "$$src" | grep -vE '^[LD]_' | \
		sed 's/^\(.*\):$$/.type \1, %%function\\n/' | tr -d '\n';; esac); \
	printf ".include \"const.inc\"\n$$inc.section .rom, \"a\"\n.thumb\n.include \"%s\"\n$$types" "$(1)" > $(@:.o=.wrap.S)
	$(AS) $(2) $(ROM_AS_FLAGS) --MD $(@:.o=.d) $(@:.o=.wrap.S) -o $@
	@# GAS also lists the bare .file name: a missing file with an empty rule counts as remade on
	@# every run (it rebuilt every object every time), so it is dropped
	@sed -i -E 's#(^|[[:space:]])[^[:space:]/\\:]+\.[sS]([[:space:]]|$$)# #g' $(@:.o=.d)
	@# like gcc -MP: every dependency gets an empty rule
	@tr ' \\' '\n\n' < $(@:.o=.d) | grep -v ':$$' | grep . | sed 's/$$/:/' >> $(@:.o=.d) || true
	@# defined labels become global; the const.inc equates every object carries are dropped
	@# (4,400 copies of them made rebuilt.elf 160 MB), except from const_symbols.o
	@: > $(@:.o=.globals); : > $(@:.o=.strip)
	@$(NM) $@ | awk '$$2 ~ /^[tdbr]$$/ && $$3 !~ /^\$$/ {print $$3 > "$(@:.o=.globals)"} \
		$$2 == "a" {print $$3 > "$(@:.o=.strip)"}'
	@set --; [ -s $(@:.o=.globals) ] && set -- --globalize-symbols=$(@:.o=.globals); \
	if [ -s $(@:.o=.strip) ] && [ "$*" != const_symbols ] && [ "$*" != c/const_symbols ]; then set -- "$$@" --strip-symbols=$(@:.o=.strip); fi; \
	if [ $$# -gt 0 ]; then $(OBJCOPY) "$$@" $@; fi
endef

# Regions share every object that is the same for all of them.  An object that differs (it has a
# source of the region, or its shared source mentions REGION_<R>: tools/gxda/regions.py) is built a
# second time as tmp/region_obj/<r>/<path>.o with REGION_<R> defined.  tools/gen_region_linker.py
# writes that list to tmp/regions/<r>.mk; make restarts itself when the file changes.
REGION_ASSET_STAMP_eu := $(STAMP_DIR)/region_assets_eu.stamp
REGION_ASSET_STAMP_jp := $(STAMP_DIR)/region_assets_jp.stamp
REGION_GOALS := $(filter all verify% progress% reassemble rebuilt_% tmp/rebuilt% tmp/region%,$(or $(MAKECMDGOALS),all))
ifneq ($(REGION_GOALS),)
ifneq ($(strip $(if $(strip $(BUILD_REGIONS)),$(foreach r,$(BUILD_REGIONS),$(if $(wildcard $(ROM_$r)),,missing)),missing)),)
$(error No ROM$(if $(REGION), for region $(REGION)) found: put your own at roms/us.gba (or roms/eu.gba, roms/jp.gba))
endif
include $(foreach r,$(BUILD_REGIONS),tmp/regions/$(r).mk)
endif

define REGION_RULES
REGION_DEF_$(1) := REGION_$(shell echo $(1) | tr a-z A-Z)=1
REGION_OBJECTS_$(1) := $$(REGION_OVERRIDES_$(1):%=tmp/region_obj/$(1)/%.o)
REGION_LINK_OBJS_$(1) := $$(filter-out $$(REGION_OVERRIDES_$(1):%=tmp/obj/%.o),$$(ROM_OBJS)) $$(REGION_OBJECTS_$(1))
tmp/region_obj/$(1)/c/%.s: $(GENERATED_ASM_DIR)/regions/$(1)/c_src/%.c
	$$(call COMPILE_C,-D$$(REGION_DEF_$(1)),$$(@:.s=.s.d))
tmp/region_obj/$(1)/c/%.s: $(C_DIR)/%.c
	$$(call COMPILE_C,-D$$(REGION_DEF_$(1)),$$(@:.s=.s.d))
tmp/region_obj/$(1)/c/%.s: $(GENERATED_ASM_DIR)/c_src/%.c
	$$(call COMPILE_C,-D$$(REGION_DEF_$(1)),$$(@:.s=.s.d))
tmp/region_obj/$(1)/%.o: $(GENERATED_ASM_DIR)/regions/$(1)/%.bin
	@mkdir -p $$(@D)
	$(OBJCOPY) -I binary -O elf32-littlearm -B arm --set-section-alignment=.data=4 \
	  --rename-section .data=.rom,alloc,load,readonly,data,contents \
	  --add-symbol $$*=.rom:0,global --strip-all $$< $$@
tmp/region_obj/$(1)/%.o: | $(STAMP_DIR)/rom_prereqs.stamp $$(REGION_ASSET_STAMP_$(1))
	$$(call ASSEMBLE_OBJECT,$$(firstword $$(wildcard $(ASM_DIR)/regions/$(1)/$$*.S $(GENERATED_ASM_DIR)/regions/$(1)/$$*.S) $$(if $$(filter c/%,$$*),tmp/region_obj/$(1)/$$*.s) $$(wildcard $(GENERATED_ASM_DIR)/$$*.S $(PREPROCESSED_ASM_DIR)/$$*.S)),-I $(GENERATED_ASM_DIR)/regions/$(1) -I $(GFX_DIR)/regions/$(1) --defsym $$(REGION_DEF_$(1)))
# C objects of the region, except those with an assembly source of their own
$$(foreach o,$$(filter c/%,$$(REGION_OVERRIDES_$(1))),$$(if $$(wildcard $(ASM_DIR)/regions/$(1)/$$(o).S),,$$(eval tmp/region_obj/$(1)/$$(o).o: tmp/region_obj/$(1)/$$(o).s)))
$$(REGION_OBJECTS_$(1):.o=.d) $$(REGION_OBJECTS_$(1):.o=.s.d): ;
-include $$(REGION_OBJECTS_$(1):.o=.d) $$(REGION_OBJECTS_$(1):.o=.s.d)
endef
$(foreach r,$(BUILD_REGIONS),$(eval $(call REGION_RULES,$(r))))

$(STAMP_DIR)/region_assets_%.stamp: tools/export_region_assets.py tools/export_card_art.py tools/format_cards.py tools/gxda/cards.py tools/gxda/paths.py tools/gxda/region_offsets.py tools/bintopng tools/pngtobin $(DATA_DIR)/regions.jsonc $(CARD_JSON) $$(ROM_$$*) $$(wildcard $(PNG_DIR)/regions/$$*/card*/*.png) | $(STAMP_DIR)/rom_prereqs.stamp
	@mkdir -p $(@D)
	python3 tools/export_region_assets.py --region $* --rom $(ROM_$*) --us-rom $(BASE_ROM)
	@touch $@

# JP differs in layout, text and assets beyond card art: extract the changed UI sheets,
# backgrounds, scenes, tile images, exam UI, events and text pool from the JP ROM and
# generate the region's own sources (tmp/generated/regions/jp/).
REGION_JP_PNGS := $(shell find $(PNG_DIR)/regions/jp -type f 2>/dev/null)
$(STAMP_DIR)/region_assets_jp.stamp: $(TEXT_POOL_DEPS) $(wildcard $(DATA_DIR)/events/jp/*.txt $(DATA_DIR)/text_pool_jp.json) tools/export_region_assets.py tools/export_card_art.py tools/format_cards.py tools/export_ui_gfx.py tools/export_scenes.py tools/bg_screens.py tools/tile_images.py tools/exam_ui.py tools/format_ui_gfx.py tools/format_scenes.py tools/pngpad.py tools/gxda/cards.py tools/gxda/paths.py tools/gxda/region_offsets.py tools/region_progress.py tools/gxda/scenes.py tools/gxda/ui_gfx.py tools/gxda/sprites.py tools/bintopng tools/pngtobin $(DATA_DIR)/regions.jsonc $(CARD_JSON) $(DATA_DIR)/ui_gfx.jsonc $(DATA_DIR)/bg_screens.jsonc $(DATA_DIR)/tile_images.jsonc $(DATA_DIR)/exam_ui.jsonc $(DATA_DIR)/scene_tables.jsonc $(ROM_jp) $(REGION_JP_PNGS) $(DATA_DIR)/regions/jp/layout.json | $(STAMP_DIR)/rom_prereqs.stamp
	@mkdir -p $(@D) $(GENERATED_ASM_DIR)/regions/jp
	python3 tools/format_text_pool.py --region jp
	python3 tools/export_region_assets.py --region jp --rom $(ROM_jp) --us-rom $(BASE_ROM)
	python3 tools/export_ui_gfx.py --region jp --force
	python3 tools/bg_screens.py export --region jp --force
	python3 tools/export_scenes.py --region jp --force
	python3 tools/tile_images.py export --region jp --force
	python3 tools/exam_ui.py --region jp export --force
	python3 tools/format_ui_gfx.py --region jp
	python3 tools/format_scenes.py --region jp
	python3 tools/bg_screens.py format --region jp
	python3 tools/tile_images.py format --region jp
	python3 tools/exam_ui.py --region jp format
	@touch $@

# One stamp stands for "every generated source and bin exists": 4,593 objects each listing
# thousands of prerequisites would make the dependency graph (and make's memory) explode.
$(STAMP_DIR)/rom_prereqs.stamp: $(ROM_PREREQS) $(CONST_SYMBOLS_S) $(C_S_FILES)
	@mkdir -p $(@D)
	@touch $@

tmp/obj/%.o: | $(STAMP_DIR)/rom_prereqs.stamp
	$(call ASSEMBLE_OBJECT,$(if $(filter c/%,$*),$*.s,$(firstword $(wildcard $(GENERATED_ASM_DIR)/$*.S $(PREPROCESSED_ASM_DIR)/$*.S))))

$(ROM_OBJS:.o=.d): ;
-include $(ROM_OBJS:.o=.d)

# The cartridge header (src/ld/boot.ld: entry branch + zeros) is zero space until gbafix writes the
# logo, title, codes and checksum.  gbafix is devkitPro's gba-tools, vendored into
# gitignored tools/gba-tools (git clone https://github.com/devkitPro/gba-tools).
GBAFIX := tools/gba-tools/gbafix
GBAFIX_FLAGS := -tYUGIOHGXDA -cBYGE -mA4 -r0
tools/pngtobin: tools/pngtobin.nim
	nim c -d:release --hints:off --nimcache:tmp/nimcache -o:$@ $<
$(GBAFIX): tools/gba-tools/src/gbafix.c
	cc -O2 -o $@ $<
tools/gba-tools/src/gbafix.c:
	@echo 'gbafix missing: git clone https://github.com/devkitPro/gba-tools tools/gba-tools' && false

tmp/regions/%.ld tmp/regions/%.mk &: tools/gen_region_linker.py tools/gxda/regions.py $(LINKER_SCRIPT) $(ROM_LD) $(DATA_DIR)/regions.jsonc $(STAMP_DIR)/rom_prereqs.stamp $$(REGION_ASSET_STAMP_$$*)
	@mkdir -p $(@D)
	python3 tools/gen_region_linker.py $* tmp/regions/$*.ld --config $(DATA_DIR)/regions.jsonc

tmp/rebuilt_%.raw: $$(REGION_LINK_OBJS_$$*) tmp/regions/%.ld $(GBAFIX)
	$(file >tmp/obj/objects_$*.rsp,$(REGION_LINK_OBJS_$*))
	$(LD) -T tmp/regions/$*.ld -Map tmp/rebuilt_$*.map @tmp/obj/objects_$*.rsp -o tmp/rebuilt_$*.elf
	$(OBJCOPY) -O binary tmp/rebuilt_$*.elf $@
	@# the analysis tools read the US symbols from tmp/rebuilt.elf
	$(if $(filter us,$*),ln -f tmp/rebuilt_us.elf tmp/rebuilt.elf && ln -f tmp/rebuilt_us.map tmp/rebuilt.map)

# Write the region's cartridge header with gbafix and match the target ROM size.
rebuilt_%.gba: tmp/rebuilt_%.raw tools/build_region.py $(DATA_DIR)/regions.jsonc $(GBAFIX)
	python3 tools/build_region.py $* $< $@ --rom $(ROM_$*) --gbafix $(GBAFIX)

.PHONY: verifyUS verifyEU verifyJP progressUS progressEU progressJP
verifyUS: rebuilt_us.gba
	@python3 tools/romdiff.py $(ROM_us) $<
verifyEU: rebuilt_eu.gba
	@python3 tools/romdiff.py $(ROM_eu) $<
verifyJP: rebuilt_jp.gba
	@python3 tools/romdiff.py $(ROM_jp) $<

# Per-object masked comparison against a region ROM (progress benchmark before
# full verify succeeds).
progressUS: tmp/rebuilt_us.raw
	python3 tools/region_progress.py us
progressEU: tmp/rebuilt_eu.raw
	python3 tools/region_progress.py eu
progressJP: tmp/rebuilt_jp.raw
	python3 tools/region_progress.py jp

verify: $(foreach r,$(BUILD_REGIONS),verify$(shell echo $(r) | tr a-z A-Z))

clean:
	rm -rf tmp $(foreach r,$(REGIONS),rebuilt_$(r).gba)
