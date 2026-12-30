#include "global.h"
#include "card_types.h"
#include "structs/TextState.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/SaveData.h"
#include "card_predicates/fusion_effect_monster_cases.inc"
#include "card_predicates/ritual_effect_monster_cases.inc"

extern const char *const type_names[], *const spelltrap_subtype_names[];
extern const u32 card_desc_offsets_lookup[];
extern const char card_descriptions[];
void FastClearMemory(void *dst, u32 size);
void StrCat(char *out, const char *text);
s32 StringLength(const char *text);
void DrawCardDetailText(const char *text);

static inline u16 *CellAt(u16 *map, u16 x, u16 y) {
    return map + (x + y * BG_MAP_WIDTH);
}

/* the Japanese ROM has a setting, the others go by the cartridge's country */
#define TEXT_LANGUAGE() (REGION_JP ? SAVE_LANGUAGE : CARTRIDGE_GAME_CODE[1] >> 8)

#define KIND_TILE  0x15E
#define KIND_WIDTH 18

/* what kind of card it is ("Dragon/Fusion/Effect") and its text */
void DrawCardDetailDescription(u16 card) {
    char text[128];
    s32 background = 6;
    u16 *map = BG_MAP(3);
    u16 tile = KIND_TILE;
    s32 y, row, x;
    s32 marked;
    u16 language;
    char japanese = REGION_JP ? 0 : 'J'; /* as a TEXT_LANGUAGE */

    FastClearMemory(text, 64);
    switch ((s32)CARD_STATS_RACE(card_stats[card])) {
        case TYPE_SPELL:
        case TYPE_TRAP:
            if (CARD_STATS_SUBTYPE(card_stats[card]))
                StrCat(text, spelltrap_subtype_names[CARD_STATS_SUBTYPE(card_stats[card])]);
            if (CARD_STATS_RACE(card_stats[card]) == TYPE_SPELL) background = 4;
            else background = 3;
            break;
        default:
            StrCat(text, type_names[CARD_STATS_RACE(card_stats[card])]);
            switch ((s32)CARD_STATS_CATEGORY(card_stats[card])) {
                case CATEGORY_NORMAL:
                    break;
                case CATEGORY_EFFECT:
                    marked = 0;
                    if (GetToonClass(card)) {
                        StrCat(text, str_toon);
                        marked = 1;
                    }
                    if (IsSpiritMonster(card)) {
                        StrCat(text, str_spirit);
                        marked = 1;
                    }
                    if (IsUnionMonster(card)) {
                        StrCat(text, str_union);
                        marked = 1;
                    }
                    if (!marked) StrCat(text, str_effect);
                    break;
                case CATEGORY_FUSION:
                    switch (card_number_to_id[card]) {
                        FUSION_EFFECT_MONSTER_CASES
                        StrCat(text, str_fus_ef);
                        break;
                        default:
                            StrCat(text, str_fusion);
                            break;
                    }
                    break;
                case CATEGORY_RITUAL:
                    switch (card_number_to_id[card]) {
                        RITUAL_EFFECT_MONSTER_CASES
                        StrCat(text, str_rit_ef);
                        break;
                        default:
                            StrCat(text, str_ritual);
                            break;
                    }
                    break;
            }
            break;
    }
    TextState.ascii = REGION_JP ? SAVE_LANGUAGE != 0 : TEXT_LANGUAGE() != japanese;
    TextState.large = 1;
    if (StringLength(text) * GetCharacterWidth() > 120) TextState.large = 0;
    language = TEXT_LANGUAGE();
    y = language == japanese ? 3 : 2;
    SELECT_FONT_GLYPHS();
    InitTextCanvasWrap(KIND_WIDTH, 2, 1, 2);
    DrawText(2, y, TEXT_DARK_GRAY, text);
    CopyTextToBg(BG_TILE_ADDRESS(1, KIND_TILE), background);
    for (row = 0; row < 2; row++)
        for (x = 0; x < KIND_WIDTH; x++) *CellAt(map, x + 14, row) = tile++;
    DrawCardDetailText(card_descriptions + card_desc_offsets_lookup[card]);
}
