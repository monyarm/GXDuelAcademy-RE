#include "global.h"
#include "card_ids.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/card.h"
#include "game/duel.h"

s32 CountEmptyFieldSlots(u32 player);
void SetTargetSelectRequest(u32 player, enum TargetRequest request, u32 card, u32 source);
void RecordSpecialSummon(u32 player, u32 location, u32 defense, u32 face_up, u32 flags);

/* each player, the turn player first, puts a monster from their own Graveyard on the field: face-down for The Shallow
   Grave, face-up for the cut card */
enum EffectHandlerStep EffectShallowGrave(struct CardEffectArgs *args)
{
    u32 turn_player;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    if (card_number_to_id[LOCATION_CARD(args->location).card] == CARD_ORD_4923 &&
        args->origin != ORIGIN_GRAVEYARD) {
        QueueActionParams(PLAYER_ACTION(args->player, ACTION_SET_CARD_FLAG), args->location,
                          CARD_FLAG_ONCE_PER_TURN_EFFECT);
        return EFFECT_HANDLER_STEP_DONE;
    }
    switch (EffectContext.handler_step) {
        case 128:
            EffectContext.handler_counter = DUEL_FIELD->select.turn_player;
            EffectContext.handler_step--;
        case 127:
            if (CountEmptyFieldSlots(EffectContext.handler_counter) > 0 &&
                CountEffectCandidates(EffectContext.handler_counter,
                                      card_number_to_id[LOCATION_CARD(args->location).card],
                                      args->location) > 0) {
                SetTargetSelectRequest(EffectContext.handler_counter, REQUEST_MONSTER_TO_SUMMON,
                                       LOCATION_CARD(args->location).card, args->location);
                return 126;
            }
            return 124;
        case 126:
            QueueActionParam(ACTION_SHOW_CARD, DUEL_FIELD->select.answers[0]);
            return 125;
        case 125:
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_ORD_4923:
                    RecordSpecialSummonAskPosition(EffectContext.handler_counter,
                                                   DUEL_FIELD->select.answers[0], 0, 16);
                    break;
                case CARD_THE_SHALLOW_GRAVE:
                    RecordSpecialSummon(EffectContext.handler_counter, DUEL_FIELD->select.answers[0], 1, 0,
                                        48);
                    break;
            }
            return 124;
        case 124:
            EffectContext.handler_counter = OPPONENT(EffectContext.handler_counter);
            turn_player = DUEL_FIELD->select.turn_player;
            if (EffectContext.handler_counter != turn_player) return 127;
            return EFFECT_HANDLER_STEP_100;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
