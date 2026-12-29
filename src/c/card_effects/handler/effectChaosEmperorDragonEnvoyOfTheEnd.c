#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);
void CleanupCardActions(void);
void ProcessCardActions(void);
void InflictDamage(u32 player, u32 amount);

/* 300 damage for each card that went to the Graveyard; Tokens do not count */
enum EffectHandlerStep EffectChaosEmperorDragonEnvoyOfTheEnd(struct CardEffectArgs *args)
{
    s32 player, i;

    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            EffectContext.handler_value = 0;
            CleanupCardActions();
            for (player = 0; player < 2; player++) {
                u16 *count = &EffectContext.handler_value;

                for (i = 0; i <= ZONE_FIELD; i++) {
                    u32 location = DUEL_FIELD->select.field[player][i];

                    if (location != LOCATION_NONE) {
                        SendCardToGraveyard(location, CARD_DESTINATION_GRAVEYARD, args->location);
                        if (!IS_TOKEN_SLOT(LOCATION_SLOT(location))) (*count)++;
                    }
                }
                for (i = 0; i < Duelist[player].hand_count; i++) {
                    SendCardToGraveyard(Duelist[player].hand[i], CARD_DESTINATION_GRAVEYARD, args->location);
                    (*count)++;
                }
            }
            ProcessCardActions();
            return EFFECT_HANDLER_STEP_127;
        case EFFECT_HANDLER_STEP_127:
            InflictDamage(OPPONENT(args->player), EffectContext.handler_value * 300);
            return EFFECT_HANDLER_STEP_126;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
