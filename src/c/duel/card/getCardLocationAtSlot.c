#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "structs/DuelField.h"

/* the location of the card at a place of a player's zone; -1 when no card is there */
s32 GetCardLocationAtSlot(s32 player, u32 zone, s32 index) {
    u16 place = (player & 1) << 7 | (zone & 127);
    s32 i, j;

    switch (zone) {
        case ZONE_MONSTER:
        case ZONE_SPELL_TRAP:
        case ZONE_FIELD:
            return DUEL_FIELD->select.field[player][zone + index];
        case ZONE_HAND:
            return Duelist[player].hand[index];
        case ZONE_DECK:
            return Duelist[player].deck[index];
        case ZONE_GRAVEYARD:
            return Duelist[player].graveyard[index];
        case ZONE_FUSION_DECK:
            return Duelist[player].fusion_deck[index];
        case ZONE_REMOVED:
            return Duelist[player].removed[index];
    }
    for (i = 0; i <= 1; i++) {
        for (j = 0; j < Duelist[i].slots_used; j++) {
            if (Duelist[i].cards[j].zone == place && Duelist[i].cards[j].zone_index == index)
                return (i & 1) << 7 | (j & 127);
        }
    }
    return -1;
}
