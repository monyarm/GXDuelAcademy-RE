#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectLabyrinthOfNightmare(struct CardEffectArgs *args)
{
    s32 i;
    if (!args->negated)
        if (args->origin == ORIGIN_FACE_UP) {
            s32 player = DUEL_FIELD->select.turn_player;
            for (i = 0; i <= 4; i++) {
                u8 location = DUEL_FIELD->select.field[player][i];
                if (location != LOCATION_NONE && LOCATION_U8_CARD(location).face_up)
                    ChangeBattlePosition(args->player, location, 0, 0);
            }
        }
    return EFFECT_HANDLER_STEP_DONE;
}
