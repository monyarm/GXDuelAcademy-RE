#include "global.h"
#include "card_ids.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "game/card.h"
#include "game/duel.h"

/* Trap Cards that are activated when the opponent attacks; two need a monster in the right position */
s32 ConditionAttackDeclared(struct CardEffectArgs *args) {
    CountMonsters(args->player);
    CountMonsters(OPPONENT(args->player));
    if (LOCATION_PLAYER(LOCATION_CARD(args->event_value).zone) == args->player) return 0;
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_NEGATE_ATTACK:
        case CARD_ENCHANTED_JAVELIN:
        case CARD_MASK_OF_WEAKNESS:
        case CARD_MAGIC_CYLINDER:
        case CARD_CALAMITY_OF_THE_WICKED:
        case CARD_SAKURETSU_ARMOR:
        case CARD_DRAINING_SHIELD:
            return 1;
        case CARD_WIDESPREAD_RUIN:
        case CARD_MIRROR_FORCE:
            if (CountCardInZones(0, LOCATION_NONE, (u16)PLAYER_MASK(OPPONENT(args->player)),
                                 ZONE_MASK_MONSTER, STATE_FACE_UP | STATE_ATTACK, 1))
                return 1;
            return 0;
        case CARD_DARK_MIRROR_FORCE:
            if (CountCardInZones(0, LOCATION_NONE, (u16)PLAYER_MASK(OPPONENT(args->player)),
                                 ZONE_MASK_MONSTER, STATE_FACE_DOWN | STATE_FACE_UP | STATE_DEFENSE, 1))
                return 1;
            return 0;
    }
    return 0;
}
