#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "game/duel.h"
#include "game/random.h"
#include "structs/EffectContext.h"

/* rolls a die in the Standby Phase and destroys the opponent's monster in the zone of that number; a 6 is rolled
   again */
enum EffectHandlerStep EffectNeedleWall(struct CardEffectArgs *args)
{
    s32 roll;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    if (args->event != 2 || args->origin != ORIGIN_FACE_UP) return EFFECT_HANDLER_STEP_DONE;
    if (LOCATION_PLAYER(LOCATION_CARD(args->location).zone) != DUEL_FIELD->select.turn_player ||
        LOCATION_SLOT(LOCATION_CARD(args->location).zone) != ZONE_SPELL_TRAP)
        return EFFECT_HANDLER_STEP_DONE;
    roll = Random() % 6 + 1;
    QueueActionParam(PLAYER_ACTION(args->player, ACTION_ROLL_DIE), (u16)roll);
    switch (roll) {
        case 6:
            return 128;
        case 1:
        case 2:
        case 3:
        case 4:
        case 5:
            if (DUEL_FIELD->select.field[1 - args->player][roll - 1] != LOCATION_NONE) {
                QueueActionParam(ACTION_REFRESH_SELECTED_CARD,
                                 DUEL_FIELD->select.field[1 - args->player][roll - 1]);
                DestroyCard(args->player, DUEL_FIELD->select.field[1 - args->player][roll - 1],
                            args->location);
            }
            break;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
