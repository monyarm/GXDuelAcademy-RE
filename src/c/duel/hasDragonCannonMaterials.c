#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"

extern const struct
{
    u16 card;
    u16 materials[3]; /* the last one 0 for a fusion of two */
} ai_group_dragon_cannon_materials[4];

/* whether a player's field holds every material of one of the four fusions with Dragon Cannon's parts */
s32 HasDragonCannonMaterials(s32 player, u16 card) {
    s32 found = -1;
    u16 present = 0;
    u32 i;

    for (i = 0; i <= 3 && found == -1; i++) {
        if (ai_group_dragon_cannon_materials[i].card == card_number_to_id[card]) found = i;
    }
    if (found == -1) return 0;
    if (ai_group_dragon_cannon_materials[found].materials[2] == 0) present = 4;
    for (i = 0; (s32)i <= 9; i++) {
        u32 location = DUEL_FIELD->select.field[player][i];

        if (location == LOCATION_NONE || IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))) continue;
        if (card_number_to_id[LOCATION_U8_CARD(location).card] ==
            ai_group_dragon_cannon_materials[found].materials[0])
            present |= 1;
        if (card_number_to_id[LOCATION_U8_CARD(location).card] ==
            ai_group_dragon_cannon_materials[found].materials[1])
            present |= 2;
        if (card_number_to_id[LOCATION_U8_CARD(location).card] ==
            ai_group_dragon_cannon_materials[found].materials[2])
            present |= 4;
    }
    if (present == 7) return 1;
    return 0;
}
