#include "global.h"
#include "structs/Duelist.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 CanBeSpecialSummonedByEffect(u32 player, u32 location);
s32 CannotBeSpecialSummoned(u16 card);
s32 IsSpiritMonster(u16 card);
void CleanupCardActions(void);
void MoveCardToHand(u32 player, u32 location, u32 source);
void ProcessCardActions(void);
void QueueShowCardCutIn(u32 player, u32 location);
void RecordSpecialSummonAskPosition(u32 player, u32 location, u32 face_up, enum SummonFlags flags);
void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);

/* the player whose five cards are picked up */
#define PICKING_PLAYER EffectContext.handler_counter

#define START_PICKING                                                    \
    EffectContext.handler_location = Duelist[PICKING_PLAYER].hand_count; \
    EffectContext.handler_value = 0

/* destroys all monsters; both players pick up five cards and summon the monsters of Level 4 or lower among them */
enum EffectHandlerStep EffectCyberJar(struct CardEffectArgs *args)
{
    s32 i, k;
    s32 first_player;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            CleanupCardActions();
            for (i = 0; i < 2; i++) {
                for (k = 0; k < 5; k++) {
                    u32 location = DUEL_FIELD->select.field[i][k];

                    if (location != LOCATION_NONE)
                        SendCardToGraveyard(location,
                                            CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED |
                                                CARD_DESTINATION_GRAVEYARD,
                                            args->location);
                }
            }
            ProcessCardActions();
            PICKING_PLAYER = DUEL_FIELD->select.turn_player;
            START_PICKING;
            return EFFECT_HANDLER_STEP_127;
        case EFFECT_HANDLER_STEP_127:
            for (i = 0; i < 5 && i < Duelist[PICKING_PLAYER].deck_count; i++) {
                u32 location = Duelist[PICKING_PLAYER].deck[i];
                u32 card = LOCATION_CARD(location).card;
                u32 to_hand = 1;

                QueueShowCardCutIn(PICKING_PLAYER, location);
                if (CARD_STATS_RACE(card_stats[card]) <= TYPE_REPTILE &&
                    CARD_STATS_LEVEL(card_stats[card]) <= 4u && !IsSpiritMonster(card) &&
                    !CannotBeSpecialSummoned(card) && CanBeSpecialSummonedByEffect(args->player, location)) {
                    EffectContext.handler_cards[EffectContext.handler_value++] = location;
                    to_hand = 0;
                }
                if (to_hand) {
                    MoveCardToHand(args->player, location, args->location);
                    EffectContext.handler_location++;
                }
            }
            return EFFECT_HANDLER_STEP_126;
        case EFFECT_HANDLER_STEP_126:
            if (EffectContext.handler_value) {
                EffectContext.handler_value--;
                RecordSpecialSummonAskPosition(
                    PICKING_PLAYER, EffectContext.handler_cards[EffectContext.handler_value], 0, 0);
                return EFFECT_HANDLER_STEP_126;
            }
            PICKING_PLAYER = 1 - PICKING_PLAYER;
            START_PICKING;
            first_player = DUEL_FIELD->select.turn_player;
            if (PICKING_PLAYER != first_player) return EFFECT_HANDLER_STEP_127;
            return EFFECT_HANDLER_STEP_120;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
