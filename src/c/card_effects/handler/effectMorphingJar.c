#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

void CleanupCardActions(void);
void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);
void ProcessCardActions(void);
void DrawCards(u32 player, u32 count);

enum EffectHandlerStep EffectMorphingJar(struct CardEffectArgs *args)
{
    s32 player, i;

    if (args->negated) return 0;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            CleanupCardActions();
            for (player = 0; player < 2; player++)
                for (i = 0; i < Duelist[player].hand_count; i++)
                    SendCardToGraveyard(GetHandCardU8(player, i), CARD_DESTINATION_GRAVEYARD, args->location);
            ProcessCardActions();
            return EFFECT_HANDLER_STEP_127;
        case EFFECT_HANDLER_STEP_127:
            DrawCards(args->player, 5);
            DrawCards(1 - args->player, 5);
            return EFFECT_HANDLER_STEP_10;
    }
    return 0;
}
