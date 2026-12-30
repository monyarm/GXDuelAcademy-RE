#include "global.h"
#include "card_ids.h"
#include "card_predicates/each_burn.inc"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 GetOriginalAtk(u32 location);
void InflictDamage(s32 player, s32 amount);

#define BURN(amount)                               \
    InflictDamage(OPPONENT(args->player), amount); \
    break;

/* damage by a number that is part of the card */
enum EffectHandlerStep EffectBurn(struct CardEffectArgs *args)
{
    s32 spells, i;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        EACH_BURN(BURN)
        case CARD_TREMENDOUS_FIRE:
            InflictDamage(OPPONENT(args->player), 1000);
            InflictDamage(args->player, 500);
            break;
        case CARD_KOZAKYS_SELF_DESTRUCT_BUTTON:
            InflictDamage(args->player, 1000);
            break;
        case CARD_RESTRUCTER_REVOLUTION:
            if (Duelist[OPPONENT(args->player)].hand_count)
                InflictDamage(OPPONENT(args->player), Duelist[OPPONENT(args->player)].hand_count * 200);
            break;
        case CARD_DES_KOALA:
            if (Duelist[OPPONENT(args->player)].hand_count)
                InflictDamage(OPPONENT(args->player), Duelist[OPPONENT(args->player)].hand_count * 400);
            break;
        case CARD_GOBLIN_THIEF:
            InflictDamage(OPPONENT(args->player), 500);
            GainLifePoints(args->player, 500);
            break;
        case CARD_CEMETARY_BOMB:
            if (Duelist[OPPONENT(args->player)].graveyard_count)
                InflictDamage(OPPONENT(args->player), Duelist[OPPONENT(args->player)].graveyard_count * 100);
            break;
        case CARD_GIANT_KOZAKY:
            InflictDamage(args->player, GetOriginalAtk(args->location));
            break;
        case CARD_MAGICAL_EXPLOSION:
            spells = 0;
            for (i = 0; i < Duelist[args->player].graveyard_count; i++)
                if (LOCATION_CARD(Duelist[args->player].graveyard[i]).race == TYPE_SPELL) spells++;
            if (spells > 0) InflictDamage(OPPONENT(args->player), spells * 200);
            break;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
