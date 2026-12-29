#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

u16 CanTributeCard(u32 location, enum TributeFor purpose, u32 card);

/* in the player's Standby Phase, with two monsters to destroy */
s32 ConditionBlastJuggler(struct CardEffectArgs *args) {
    s32 count, player, slot;

    if (DUEL_FIELD->select.turn_player == args->player && DUEL_FIELD->select.phase == PHASE_STANDBY) {
        if (!CanTributeCard(args->location, TRIBUTE_FOR_EFFECT, args->location)) return 0;
        count = 0;
        for (player = 0; player < 2; player++) {
            for (slot = 0; slot < 5; slot++) {
                if (CanTargetBlastJuggler(args, DUEL_FIELD->select.field[player][slot])) {
                    count++;
                    if (count > 1) return 1;
                }
            }
        }
    }
    return 0;
}
