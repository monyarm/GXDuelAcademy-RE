#include "global.h"
#include "card_ids.h"
#include "card_predicates/named_dark_magician_cases.inc"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionDarkMagicianOnField(struct CardEffectArgs *args) {
    s32 i;
    u8 location;
    SWITCH_CARDS_IN_ZONES(i, location, args->player, ZONE_MONSTER, ZONE_SPELL_TRAP + 4) {
        NAMED_DARK_MAGICIAN_CASES
        if (LOCATION_U8_CARD(location).face_up) return 1;
    }
    return 0;
}
