#include "global.h"
#include "card_types.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

void QueueShowCardToGraveyard(u32 player, u32 location);
void MoveCardToGraveyard(u32 player, u32 location, u32 source);
void QueueShowDeckTopCard(u32 player, u32 location);
void MoveCardToHand(u32 player, u32 location, u32 source);

static inline u32 CardRace(u32 card) {
    return CARD_STATS_RACE(card_stats[card]);
}

/* used only by cut card 4617 (Hiro's Shadow Scout, by its Konami id: the opponent draws 3 cards, Spells go to the
   Graveyard). Moves one card of the opponent's Deck: a Spell to the Graveyard, any other to the hand. */
enum EffectHandlerStep EffectCut4617(struct CardEffectArgs *args)
{
    s32 i; /* never set in the original, so which card it takes is left to chance */
    u32 location;
    u32 top = Duelist[OPPONENT(args->player)].deck[0]; /* never used */

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;

    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            EffectContext.handler_counter = 3;
            EffectContext.handler_step--;
        case EFFECT_HANDLER_STEP_127:
            if (Duelist[OPPONENT(args->player)].deck_count == 0) return EFFECT_HANDLER_STEP_DONE;

            location = Duelist[OPPONENT(args->player)].deck[i];
            if (CardRace(LOCATION_CARD(location).card) == TYPE_SPELL) {
                QueueShowCardToGraveyard(args->player, location);
                MoveCardToGraveyard(args->player, location, args->location);
            } else {
                QueueShowDeckTopCard(args->player, location);
                MoveCardToHand(args->player, location, args->location);
            }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
