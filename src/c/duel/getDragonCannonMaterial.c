#include "global.h"
#include "structs/TextState.h"
#include "game/card.h"

extern const struct
{
    u16 card;
    u16 materials[3];
} ai_group_dragon_cannon_materials[4];

/* a material of one of the four fusions with Dragon Cannon's parts */
u16 GetDragonCannonMaterial(u16 card, s32 which) {
    s32 found = -1;
    u32 i;

    for (i = 0; i <= 3; i++)
        if (ai_group_dragon_cannon_materials[i].card == card_number_to_id[card]) found = i;
    if (found != -1) {
        switch (which) {
            case 0:
                return ai_group_dragon_cannon_materials[found].materials[0];
            case 1:
                return ai_group_dragon_cannon_materials[found].materials[1];
            case 2:
                return ai_group_dragon_cannon_materials[found].materials[2];
        }
    }
    return 0;
}
