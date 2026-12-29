#include "global.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/duel.h"
#include "game/random.h"

/* rolls a die in the player's Standby Phase: 1 the player discards a card, 2 the opponent does, 3 the player draws
   a card, 4 the opponent does, 5 destroys a monster of the opponent, 6 destroys this card */
enum EffectHandlerStep EffectDangerousMachineTYPE6(struct CardEffectArgs *args)
{
    s32 i;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    if (DUEL_FIELD->select.turn_player != args->player) return EFFECT_HANDLER_STEP_DONE;
    if (args->event != 2) return EFFECT_HANDLER_STEP_DONE;
    if (args->origin != ORIGIN_FACE_UP) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            args->targets[1] = Random() % 6 + 1;
            QueueActionParam(PLAYER_ACTION(args->player, ACTION_ROLL_DIE), args->targets[1]);
            switch (args->targets[1]) {
                case 1:
                    return 120;
                case 2:
                    return 110;
                case 3:
                    DrawCards(args->player, 1);
                    return 10;
                case 4:
                    DrawCards(OPPONENT(args->player), 1);
                    return 10;
                case 5:
                    for (i = 0; i <= 4; i++)
                        if (DUEL_FIELD->select.field[OPPONENT(args->player)][i] != LOCATION_NONE)
                            return EFFECT_HANDLER_STEP_100;
                    return 20;
                case 6:
                    DestroyCard(args->player, args->location, args->location);
                    return 10;
            }
            break;
        case 120:
            RequestDiscard(args->player, 1, 0, 0);
            return 10;
        case 110:
            RequestDiscard(OPPONENT(args->player), 1, 0, 1);
            return 10;
        case EFFECT_HANDLER_STEP_100:
            AskQuestion(str_select_opponents_monster_to_destroy);
            return 99;
        case 99:
            if (PickFieldLocation(PICK_OPPONENT(PICK_MONSTER))) {
                {
                    u32 target = DUEL_FIELD->select.picked_location;
                    DestroyCard(args->player, target, args->location);
                }
                return 10;
            }
            return 99;
        case 20:
            AskQuestion(str_there_is_no_card_that_can_be_the_target);
            return 10;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
