#include "global.h"
#include "card_ids.h"
#include "card_predicates/piercing_damage_cases.inc"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

s32 CountCardInZones(enum CardId card, u32 exclude, u16 players, enum ZoneMask zones,
                     enum CardStateMask states, s32 flags);
s32 CountCardInEffect(u32 player, enum CardId card, s32 exclude);

/* whether the monster does battle damage through a Defense Position monster */
u16 HasPiercingDamage(s32 location) {
    if (Duelist[LOCATION_PLAYER(LOCATION_CARD(location).zone)].piercing_damage) return 1;
    switch (card_number_to_id[LOCATION_CARD(location).card]) {
        PIERCING_DAMAGE_CASES
        return 1;
        case CARD_GAIA_THE_DRAGON_CHAMPION:
        case CARD_GAIA_THE_FIERCE_KNIGHT:
        case CARD_SWIFT_GAIA_THE_FIERCE_KNIGHT:
            return CountCardInZones(CARD_SPIRAL_SPEAR_STRIKE, LOCATION_NONE,
                                    1 << LOCATION_PLAYER(LOCATION_CARD(location).zone), ZONE_MASK_SPELL_TRAP,
                                    STATE_FACE_UP | STATE_ATTACK | STATE_IN_EFFECT, 1);
    }
    switch (LOCATION_CARD(location).race) {
        case TYPE_BEAST:
        case TYPE_BEAST_WARRIOR:
        case TYPE_WINGED_BEAST:
            if (CountCardInZones(CARD_ENRAGED_BATTLE_OX, LOCATION_NONE,
                                 1 << LOCATION_PLAYER(LOCATION_CARD(location).zone), ZONE_MASK_MONSTER,
                                 STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 0) > 0)
                return 1;
            break;
        case TYPE_DRAGON:
            if (CountCardInEffect(LOCATION_PLAYER(LOCATION_CARD(location).zone), CARD_DRAGONS_RAGE,
                                  LOCATION_NONE) > 0)
                return 1;
            break;
    }
    return 0;
}
