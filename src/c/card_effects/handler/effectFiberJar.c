#include "global.h"
#include "structs/Duelist.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

void ActionMoveCard(u16 location, u32 place);
void DrawCards(u32 player, u32 count);

#define DECK_OF(player) CARD_PLACE(player, ZONE_DECK, 0, 1, 0)

#define SHUFFLE_IN(location)                                          \
    {                                                                 \
        ActionMoveCard(location, DECK_OF(LOCATION_PLAYER(location))); \
        if (location == args->location) shuffled_itself_in = 1;       \
    }

/* every card on the field, in the hands and in the Graveyards goes into the Decks; then both players draw 5 cards */
s32 EffectFiberJar(struct CardEffectArgs *args) {
    s32 n;
    s32 i;
    s32 shuffled_itself_in = 0;

    if (args->negated) return 0;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            for (n = 0; n < 2; n++) {
                s32 player = n ? OPPONENT(args->player) : args->player;

                for (i = 0; i < 11; i++) {
                    s32 location = DUEL_FIELD->select.field[player][i];

                    if (location != LOCATION_NONE) SHUFFLE_IN(location);
                }
                for (i = 0; i < Duelist[player].hand_count; i++) {
                    s32 location = Duelist[player].hand[i];

                    SHUFFLE_IN(location);
                }
                for (i = 0; i < Duelist[player].graveyard_count; i++) {
                    s32 location = Duelist[player].graveyard[i];

                    SHUFFLE_IN(location);
                }
            }
            if (!shuffled_itself_in) ActionMoveCard(args->location, DECK_OF(0));
            return EFFECT_HANDLER_STEP_127;
        default:
            for (n = 0; n < 2; n++) {
                s32 player = n ? OPPONENT(args->player) : args->player;

                QueueAction(PLAYER_ACTION(player, ACTION_SHUFFLE_DECK));
                DrawCards(player, 5);
            }
    }
    return 0;
}
