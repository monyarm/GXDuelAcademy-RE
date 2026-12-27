#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"

/* after a chain link: whether its Spell or Trap goes to the Graveyard. One that stays on the field goes only
   when it was negated */
s32 GoesToGraveyardAfterChain(struct CardEffectArgs *args) {
    s32 goes = 1;

    if (args->origin == ORIGIN_GRAVEYARD &&
        CARD_STATS_RACE(card_stats[LOCATION_CARD(args->location).card]) != TYPE_TRAP)
        return 0;
    switch (LOCATION_SLOT(LOCATION_CARD(args->location).zone)) {
        case ZONE_MONSTER:
        case ZONE_SPELL_TRAP:
        case ZONE_FIELD:
            break;
        default:
            return 0;
    }
    if (CARD_STATS_IS_MONSTER(card_stats[LOCATION_CARD(args->location).card])) return 0;
    if (!TestCardFlagAt(args->location, CARD_FLAG_ACTIVATED)) return 0;
    switch ((s32)CARD_STATS_SUBTYPE(card_stats[LOCATION_CARD(args->location).card])) {
        case 2 ... 4: /* the subtypes that stay */
            goes = args->goes_to_graveyard;
            break;
        default:
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_RED_GADGET_STRONGHOLD:
                    if (LOCATION_SLOT(LOCATION_CARD(args->location).zone) != ZONE_MONSTER) break;
                    /* fall through */
                case CARD_SWORDS_OF_REVEALING_LIGHT:
                case CARD_NIGHTMARES_STEELCAGE:
                case CARD_METALMORPH:
                case CARD_ORD_4078:
                case CARD_ORD_5098:
                case CARD_ORD_5275:
                    goes = args->goes_to_graveyard;
                    break;
            }
            break;
    }
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_PREMATURE_BURIAL:
        case CARD_AUTONOMOUS_ACTION_UNIT:
        case CARD_RE_FUSION - 1:
        case CARD_RE_FUSION:
            if (args->negated || TestCardFlagAt(args->location, CARD_FLAG_NEGATED)) goes = 1;
            break;
    }
    return goes;
}
