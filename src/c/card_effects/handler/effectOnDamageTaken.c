#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 CountCopiesInGraveyard(u32 player, u16 number);
void GainLifePoints(s32 player, s32 points);
void InflictDamage(s32 player, s32 amount);

/* Numinous Healer and Attack and Receive: more for each copy already in the Graveyard */
enum EffectHandlerStep EffectOnDamageTaken(struct CardEffectArgs *args)
{
    s32 copies = CountCopiesInGraveyard(args->player, card_number_to_id[LOCATION_CARD(args->location).card]);

    s32 i;

    if (!args->negated) {
        switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
            case CARD_NUMINOUS_HEALER:
                GainLifePoints(args->player, 1000);
                for (i = 0; i < copies; i++) GainLifePoints(args->player, 500);
                break;
            case CARD_ATTACK_AND_RECEIVE:
                InflictDamage(OPPONENT(args->player), 700);
                for (i = 0; i < copies; i++) InflictDamage(OPPONENT(args->player), 300);
                break;
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
