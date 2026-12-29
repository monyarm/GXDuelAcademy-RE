#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionOpponentSummon(struct CardEffectArgs *args) {
    s32 location = args->event_value;
    u32 player = LOCATION_PLAYER(LOCATION_CARD(location).zone);
    enum Zone zone = LOCATION_SLOT(LOCATION_CARD(location).zone);
    s32 atk = LOCATION_CARD(location).atk;
    s32 def = LOCATION_CARD(location).def;
    if (zone != ZONE_MONSTER) return 0;
    if (args->player == player) return 0;
    if (!LOCATION_CARD(location).face_up) return 0;
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_TRAP_HOLE:
            return atk > 999;
        case CARD_HOUSE_OF_ADHESIVE_TAPE:
            return def <= 500;
        case CARD_EATGABOON:
            return atk <= 500;
    }
    return 0;
}
