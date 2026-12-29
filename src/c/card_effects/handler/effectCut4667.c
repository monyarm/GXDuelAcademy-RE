#include "global.h"
#include "card_ids.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/EffectContext.h"

void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);
void CleanupCardActions(void);
void ProcessCardActions(void);
void QueueShowHandCard(u32 player, u32 location);
void QueueShowCardToGraveyard(u32 player, u32 location);

/* destroys the opponent's monsters on the field and in the hand with 1500 ATK or more, and for 3 turns those drawn */
enum EffectHandlerStep EffectCut4667(struct CardEffectArgs *args)
{
    s32 player = OPPONENT(args->player);
    s32 i;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    CleanupCardActions();
    for (i = 0; i <= 4; i++) {
        u32 location = DUEL_FIELD->select.field[player][i];
        s32 face_down, destroy;

        if (location == LOCATION_NONE) continue;
        face_down = LOCATION_CARD(location).face_up;
        destroy = 0;
        QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_SELECTED_CARD), (u16)location);
        if (face_down) QueueActionParams(PLAYER_ACTION(player, ACTION_FLIP_CARD), (u16)location, 0);
        if (CARD_STATS_IS_MONSTER(card_stats[LOCATION_CARD(location).card]) &&
            (s32)CARD_STATS_ATK(card_stats[LOCATION_CARD(location).card]) * 5 * 2 >= 1500)
            destroy = 1;
        if (destroy) {
            QueueShowCardToGraveyard(player, location);
            SendCardToGraveyard(location,
                                CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                                args->location);
        } else {
            QueueShowHandCard(player, location);
            if (face_down) QueueActionParams(PLAYER_ACTION(player, ACTION_FLIP_CARD), (u16)location, 0);
        }
    }
    for (i = 0; i < Duelist[player].hand_count; i++) {
        u32 location = Duelist[player].hand[i];
        s32 destroy = 0;

        if (CARD_STATS_IS_MONSTER(card_stats[LOCATION_CARD(location).card]) &&
            (s32)CARD_STATS_ATK(card_stats[LOCATION_CARD(location).card]) * 5 * 2 >= 1500)
            destroy = 1;
        QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_SELECTED_CARD), location);
        if (destroy) {
            QueueShowCardToGraveyard(player, location);
            SendCardToGraveyard(location,
                                CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                                args->location);
        } else {
            QueueShowHandCard(player, location);
        }
    }
    ProcessCardActions();
    QueueActionParams(PLAYER_ACTION(player, ACTION_CARD_EFFECT), CARD_ORD_4667, 3);
    return EFFECT_HANDLER_STEP_DONE;
}
