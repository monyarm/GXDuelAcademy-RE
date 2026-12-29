#include "global.h"
#include "card_predicates/quick_effect_cases.inc"
#include "card_ids.h"
#include "game/card.h"

s32 IsFlipEffectMonster(u16);

/* 3 Counter Traps, 2 other Traps, Quick-Play Spells and quick effects, 0 none */
s32 GetSpellSpeed(u16 card) {
    u16 id = card_number_to_id[card];
    u32 stats = card_stats[card];
    enum Type race = CARD_STATS_RACE(stats);
    enum CardCategory category = CARD_STATS_CATEGORY(stats);
    enum SpellTrapSubtype subtype = CARD_STATS_SUBTYPE(stats);

    switch (race) {
        case TYPE_TRAP:
            if (subtype == SUBTYPE_COUNTER) return 3;
            return 2;
        case TYPE_SPELL:
            if (subtype == SUBTYPE_QUICK_PLAY) return 2;
            return 1;
    }
    switch (id) {
        QUICK_EFFECT_CASES
        return 2;
    }
    if (category == CATEGORY_EFFECT) {
        if (IsFlipEffectMonster(card)) return 2;
        return 1;
    }
    return 0;
}
