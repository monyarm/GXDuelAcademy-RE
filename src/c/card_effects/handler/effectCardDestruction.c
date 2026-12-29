#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);
void CleanupCardActions(void);
void ProcessCardActions(void);
void DrawCards(u32 player, u32 count);

/* both players discard their hands and draw as many cards; targets[] holds how many, by player */
enum EffectHandlerStep EffectCardDestruction(struct CardEffectArgs *args)
{
    s32 n, i;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            CleanupCardActions();
            for (n = 0; n <= 1; n++) {
                s32 player = n ? OPPONENT(args->player) : args->player;

                args->targets[player] = Duelist[player].hand_count;
                for (i = 0; i < Duelist[player].hand_count; i++)
                    SendCardToGraveyard(Duelist[player].hand[i],
                                        CARD_MOVE_BY(args->player & 1) | CARD_DESTINATION_GRAVEYARD,
                                        args->location);
            }
            ProcessCardActions();
            return 125;
        case 125:
            for (n = 0; n <= 1; n++) {
                s32 player = n ? OPPONENT(args->player) : args->player;

                if (args->targets[player]) DrawCards(player, args->targets[player]);
            }
            return 124;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
