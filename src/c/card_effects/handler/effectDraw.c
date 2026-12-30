#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectDraw(struct CardEffectArgs *args)
{
    s32 cards, count = 0;
    if (!args->negated) {
        switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
            case CARD_ORD_4226:
            case CARD_AIRKNIGHT_PARSHATH:
            case CARD_SKELENGEL:
            case CARD_JAR_OF_GREED:
            case CARD_DES_LACOODA:
            case CARD_TOON_MASKED_SORCERER:
            case CARD_ROYAL_MAGICAL_LIBRARY:
            case CARD_MOLTEN_ZOMBIE:
            case CARD_SACRED_CRANE:
                count = 1;
                break;
            case CARD_ORD_4469:
            case CARD_CHAOS_GREED:
                count += 2;
                break;
            case CARD_CARD_OF_SANCTITY:
                cards = Duelist[args->player].hand_count;
                if (cards <= 1) count = 2 - Duelist[args->player].hand_count;
                break;
            case CARD_CORPSE_OF_YATA_GARASU:
                count = (args->targets[0] & 1) + 1;
                break;
        }
        if (count > 0) DrawCards(args->player, count);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
