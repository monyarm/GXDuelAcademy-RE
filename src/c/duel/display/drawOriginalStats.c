#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/text.h"
#include "structs/Duelist.h"
#include "structs/TokenRecord.h"

extern const struct TokenRecord token_records_lookup[];
u16 HasVariableAtkDef(u32 card);
s32 F_080DD924(u32 card);
void DrawStatTexts(u32 record);
void DrawAtkDef(u16 atk, u16 def);

/* draws the original ATK and DEF of the card at a location, for the box under the field */
void DrawOriginalStats(u8 location) {
    u32 card = LOCATION_CARD(location).card;
    s32 atk, def;
    s32 dimmed = 0;

    if ((u8)(LOCATION_SLOT(location) - 100) <= 26)
        atk = token_records_lookup[LOCATION_CARD(location).card - 1].atk;
    else atk = CARD_STATS_ATK(card_stats[card]) * 10;
    if ((u8)(LOCATION_SLOT(location) - 100) <= 26)
        def = token_records_lookup[LOCATION_CARD(location).card - 1].def;
    else def = CARD_STATS_DEF(card_stats[card]) * 10;
    InitTextCanvas8bpp(14, 2);
    if (HasVariableAtkDef(card)) {
        if (F_080DD924(card) != -1) DrawStatTexts(F_080DD924(card));
    } else DrawAtkDef(atk, def);
    CopyTextToObj((u8 *)&OBJ_VRAM + 0x7840, dimmed ? 0xF0F : 0xC0C);
}
