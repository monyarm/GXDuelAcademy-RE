#include "global.h"
#include "card_ids.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/card.h"
#include "strings/system_string.h"
#include "game/duel.h"

u16 HasZoneForSpellTrap(u32 player, u32 card_number);
s32 FindEmptySpellTrapZone(u32 player);
u32 GetCardListLocation(u32 i);
void ActionMoveCard(u32 location, u32 place);

/* places the next Spirit Message from the hand or the Deck on the field; the turn counter tells which one */
enum EffectHandlerStep EffectDestinyBoard(struct CardEffectArgs *args)
{
    char text[256];
    s32 message; /* a CARD_SPIRIT_MESSAGE_ card */
    s32 count;
    enum Zone to_zone = ZONE_SPELL_TRAP << 10;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    if (args->origin == ORIGIN_FACE_UP) {
        u32 location = args->location;
        message = LOCATION_CARD(location).turn_counter + CARD_SPIRIT_MESSAGE_I;
        switch (EffectContext.handler_step) {
            case 128:
                if (!HasZoneForSpellTrap(args->player, CardIdToNumber(message)))
                    return EFFECT_HANDLER_STEP_DONE;
                count = CountEffectCandidates(args->player,
                                              card_number_to_id[LOCATION_CARD(args->location).card], message);
                if (count == 0) return EFFECT_HANDLER_STEP_DONE;
                if (count == 1 || args->player == 1) {
                    DuelState.chosen[0].location = GetCardListLocation(0);
                    return 126;
                }
                ReplaceStringInTemplate2(text, str_select_5_s_7_in_the_list_to_place_on_the,
                                         GetCardNameFromOrdId((u16)CardIdToNumber(message)));
                AskQuestion(text);
                return 127;
            case 127:
                FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card],
                                     message);
                return 126;
            case 126:
                ActionMoveCard(DuelState.chosen[0].location,
                               CARD_MOVE_BY(args->player & 1) |
                                   ((FindEmptySpellTrapZone(args->player) & 0x3F) << 4 | to_zone) |
                                   1 << 3 /* face-up */);
                QueueActionParam(ACTION_SHOW_DESTINY_BOARD, LOCATION_CARD(location).turn_counter + 2);
                QueueActionParam(PLAYER_ACTION(args->player, ACTION_INCREMENT_TURN_COUNTER), args->location);
                return 10;
        }
        return EFFECT_HANDLER_STEP_DONE;
    }
    QueueActionParam(ACTION_RESET_TURN_COUNTER, args->location);
    QueueActionParam(ACTION_SHOW_DESTINY_BOARD, 1);
    return EFFECT_HANDLER_STEP_DONE;
}
