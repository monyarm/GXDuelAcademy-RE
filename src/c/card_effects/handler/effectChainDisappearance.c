#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/duel.h"

u32 IsFusionMonster(u32 card);
void SendCardToGraveyard(u32 location, u32 reason, u32 source);
void CleanupCardActions(void);
void ProcessCardActions(void);
s32 IsSameNameCard(u32 card, u32 other);
void QueueAction(u32 action);

#define REMOVE_CARD(at)                                                                                  \
    SendCardToGraveyard(at, CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_REMOVED, \
                        args->location)

#define REMOVE_NAMESAKES(pile)                                                             \
    {                                                                                      \
        s32 i;                                                                             \
                                                                                           \
        for (i = 0; i < Duelist[opponent].pile##_count; i++) {                             \
            u16 location = Duelist[opponent].pile[i];                                      \
                                                                                           \
            if (IsSameNameCard(LOCATION_CARD(location).card, card)) REMOVE_CARD(location); \
        }                                                                                  \
    }

/* removes the monster and those of its name in the opponent's hand and decks */
enum EffectHandlerStep EffectChainDisappearance(struct CardEffectArgs *args)
{
    u32 card = LOCATION_CARD(args->event_value).card;
    u16 opponent = OPPONENT(args->player);

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    if (IS_TOKEN_SLOT(LOCATION_SLOT(args->event_value))) return EFFECT_HANDLER_STEP_DONE;
    CleanupCardActions();
    REMOVE_CARD(args->event_value);
    REMOVE_NAMESAKES(hand);
    REMOVE_NAMESAKES(deck);
    REMOVE_NAMESAKES(fusion_deck);
    ProcessCardActions();
    if (!IsFusionMonster(card)) QueueAction(PLAYER_ACTION(opponent, ACTION_SHUFFLE_DECK));
    return EFFECT_HANDLER_STEP_DONE;
}
