#include "global.h"
#include "structs/Duelist.h"
#include "card_types.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/fuh_rin_ka_zan.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"

s32 ConditionCanDraw(struct CardEffectArgs *args, struct CardEffectArgs *target);

/* which of Fuh-Rin-Ka-Zan's effects would do something, as a mask of FUH_RIN_KA_ZAN_BIT */
u16 FuhRinKaZanEffects(struct CardEffectArgs *args, struct CardEffectArgs *target) {
    u16 possible = 0;
    s32 i;

    for (i = 0; i < 5 && !(possible & FUH_RIN_KA_ZAN_BIT(FUH_RIN_KA_ZAN_DESTROY_MONSTERS)); i++)
        if (DUEL_FIELD->select.field[OPPONENT(args->player)][i] != LOCATION_NONE)
            possible |= FUH_RIN_KA_ZAN_BIT(FUH_RIN_KA_ZAN_DESTROY_MONSTERS);
    for (i = 0; i < 11 && !(possible & FUH_RIN_KA_ZAN_BIT(FUH_RIN_KA_ZAN_DESTROY_SPELLS_TRAPS)); i++) {
        u32 location = DUEL_FIELD->select.field[OPPONENT(args->player)][i];

        if (location == LOCATION_NONE) continue;
        if (i > 4) possible |= FUH_RIN_KA_ZAN_BIT(FUH_RIN_KA_ZAN_DESTROY_SPELLS_TRAPS);
        switch ((s32)CARD_STATS_RACE(card_stats[LOCATION_U8_CARD(location).card])) {
            case TYPE_TRAP:
            case TYPE_SPELL:
                possible |= FUH_RIN_KA_ZAN_BIT(FUH_RIN_KA_ZAN_DESTROY_SPELLS_TRAPS);
        }
    }
    if (Duelist[OPPONENT(args->player)].hand_count > 1u)
        possible |= FUH_RIN_KA_ZAN_BIT(FUH_RIN_KA_ZAN_DISCARD);
    if (ConditionCanDraw(args, target) && Duelist[args->player].deck_count > 1u)
        possible |= FUH_RIN_KA_ZAN_BIT(FUH_RIN_KA_ZAN_DRAW);
    return possible;
}
