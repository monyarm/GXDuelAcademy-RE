#include "global.h"
#include "structs/Duelist.h"
#include "card_types.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"

s32 ConditionCanDraw(struct CardEffectArgs *args, struct CardEffectArgs *target);

/* which of Fuh-Rin-Ka-Zan's four effects would do something: 1 destroy the opponent's monsters, 2 their Spells and
   Traps, 4 make them discard 2 cards, 8 draw 2 cards */
u16 FuhRinKaZanEffects(struct CardEffectArgs *args, struct CardEffectArgs *target) {
    u16 possible = 0;
    s32 i;

    for (i = 0; i < 5 && !(possible & 1); i++)
        if (DUEL_FIELD->select.field[OPPONENT(args->player)][i] != LOCATION_NONE) possible |= 1;
    for (i = 0; i < 11 && !(possible & 2); i++) {
        u32 location = DUEL_FIELD->select.field[OPPONENT(args->player)][i];

        if (location == LOCATION_NONE) continue;
        if (i > 4) possible |= 2;
        switch ((s32)CARD_STATS_RACE(card_stats[LOCATION_U8_CARD(location).card])) {
            case TYPE_TRAP:
            case TYPE_SPELL:
                possible |= 2;
        }
    }
    if (Duelist[OPPONENT(args->player)].hand_count > 1u) possible |= 4;
    if (ConditionCanDraw(args, target) && Duelist[args->player].deck_count > 1u) possible |= 8;
    return possible;
}
