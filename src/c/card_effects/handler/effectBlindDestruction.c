#include "global.h"
#include "structs/CardEffectArgs.h"
#include "game/duel.h"
#include "game/card.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/CardStats.h"

enum EffectHandlerStep EffectBlindDestruction(struct CardEffectArgs *args)
{
    s32 die;
    s32 i, player;
    if (!args->negated) {
        if (args->origin == ORIGIN_FACE_UP && args->event == STANDBY_PHASE) {
            die = Random() % 6 + 1;
            QueueActionParam(PLAYER_ACTION(args->player, ACTION_ROLL_DIE), die);
            CleanupCardActions();
            for (player = 0; player <= 1; player++) {
                for (i = 0; i <= 4; i++) {
                    s32 location = DUEL_FIELD->select.field[player][i];
                    if (location != LOCATION_NONE && CanTargetChaosEnd(args, location) &&
                        LOCATION_CARD(location).face_up) {
                        u8 hit = 0;
                        switch (die) {
                            case 1:
                            case 2:
                            case 3:
                            case 4:
                            case 5:
                                if (LOCATION_CARD(location).level == die) hit = 1;
                                break;
                            case 6:
                                if (LOCATION_CARD(location).level > 5u) hit = 1;
                                break;
                        }
                        if (hit)
                            SendCardToGraveyard(location,
                                                CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED |
                                                    CARD_DESTINATION_GRAVEYARD,
                                                args->location);
                    }
                }
            }
            ProcessCardActions();
        } else {
            QueueActionParams3(ACTION_SET_CARD_EFFECT_FLAGS, args->location, 0xFFFF, 0xFFFF);
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
