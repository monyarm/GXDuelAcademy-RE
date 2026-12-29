#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/EffectContext.h"

s32 IsSameNameCard(u16 card, u16 other);
void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);
void CleanupCardActions(void);
void ProcessCardActions(void);

/* destroys the cards with the name of the Summoned monster in the hand and the Deck (or the Fusion Deck) of its controller */
enum EffectHandlerStep EffectChainDestruction(struct CardEffectArgs *args)
{
    u16 card = LOCATION_CARD(args->event_value).card;
    u16 slot = LOCATION_SLOT(args->event_value);
    u16 player = LOCATION_PLAYER(LOCATION_CARD(args->event_value).zone);
    s32 i;
    u16 location;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    if (IS_TOKEN_SLOT(slot)) return EFFECT_HANDLER_STEP_DONE;
    CleanupCardActions();
    for (i = 0; i < Duelist[player].hand_count; i++) {
        location = Duelist[player].hand[i];
        if (IsSameNameCard(LOCATION_CARD(location).card, card))
            SendCardToGraveyard(location,
                                CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                                args->location);
    }
    for (i = 0; i < Duelist[player].fusion_deck_count; i++) {
        location = Duelist[player].fusion_deck[i];
        if (IsSameNameCard(LOCATION_CARD(location).card, card))
            SendCardToGraveyard(location,
                                CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                                args->location);
    }
    for (i = 0; i < Duelist[player].deck_count; i++) {
        location = Duelist[player].deck[i];
        if (IsSameNameCard(LOCATION_CARD(location).card, card))
            SendCardToGraveyard(location,
                                CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                                args->location);
    }
    ProcessCardActions();
    if (!IsFusionMonster(card)) QueueAction(PLAYER_ACTION(player, ACTION_SHUFFLE_DECK));
    return EFFECT_HANDLER_STEP_DONE;
}
