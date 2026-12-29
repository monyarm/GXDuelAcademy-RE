#include "global.h"
#include "game/duel.h"
#include "game/card.h"
#include "card_ids.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectDiceStatChange(struct CardEffectArgs *args)
{
    s32 player;
    s32 i;
    s32 die = Random() % 6 + 1;
    if (!args->negated) {
        switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
            case CARD_GRACEFUL_DICE:
                player = args->player;
                break;
            case CARD_SKULL_DICE:
                player = OPPONENT(args->player);
                break;
        }
        QueueActionParams(PLAYER_ACTION(args->player, ACTION_ROLL_DIE), (u16)die, 0);
        for (i = 0; i <= 4; i++) {
            s32 location = DUEL_FIELD->select.field[player][i];
            if (location != LOCATION_NONE && LOCATION_CARD(location).face_up) {
                QueueLinkCardOrZone(args->player, args->location, location, die * 16 | CARD_LINK_THIS_TURN);
                QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_CARD_STATS), location);
            }
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
