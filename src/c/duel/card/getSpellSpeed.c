#include "global.h"
#include "card_ids.h"
#include "game/card.h"

s32 IsFlipEffectMonster(u16);

/* the Spell Speed of a card: 3 Counter Traps, 2 other Traps, Quick-Play Spells and quick effects, 0 none */
s32 GetSpellSpeed(u16 card) {
    u16 id = card_number_to_id[card];
    u32 stats = card_stats[card];
    u32 race = CARD_STATS_RACE(stats);
    u32 category = (stats & 0xC0000) >> 18;
    u32 subtype = (stats & 0xE0000) >> 17;

    switch (race) {
        case TYPE_TRAP:
            if (subtype == SUBTYPE_COUNTER) return 3;
            return 2;
        case TYPE_SPELL:
            if (subtype == SUBTYPE_QUICK_PLAY) return 2;
            return 1;
    }
    switch (id) {
        case CARD_DARK_PALADIN:
        case CARD_INJECTION_FAIRY_LILY:
        case CARD_MARYOKUTAI:
        case CARD_A_TEAM_TRAP_DISPOSAL_UNIT:
        case CARD_THEINEN_THE_GREAT_SPHINX:
        case CARD_WINGED_KURIBOH_LV10:
            return 2;
    }
    if (category == 1) {
        if (IsFlipEffectMonster(card)) return 2;
        return 1;
    }
    return 0;
}
