#include "global.h"
#include "structs/Duelist.h"
#include "card_types.h"
#include "game/duel.h"
#include "structs/DuelField.h"

u32 CanBanishFromGraveyard(u32 player);

/* Megarock Dragon: a Rock-Type monster in the Graveyard to banish */
s32 CanSummonMegarockDragon(u32 player) {
    s32 i;

    if (!CanBanishFromGraveyard(player)) return 0;
    for (i = 0; i < Duelist[player].graveyard_count; i++)
        if (LOCATION_U8_CARD(Duelist[player].graveyard[i]).race == TYPE_ROCK) return 1;
    return 0;
}
