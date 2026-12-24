#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/AiSummon.h"
#include "structs/DuelField.h"

extern const u16 card_number_to_id[];

u16 CanTributeCard(u32 location, u32 kind, u32 except);

/* finds the monsters on the AI's field to remove from play for XYZ-Dragon Cannon and its like, the card at
   `location`; 1 if all are there */
u32 FindUnionFusionMaterials(u16 location, struct AiSummon *summon) {
    u32 found = 0;
    s32 i;

    for (i = 0; i < 5; i++) {
        u32 at = DUEL_FIELD->select.field[1][i];

        if (at == LOCATION_NONE || IS_TOKEN_SLOT_U32(LOCATION_SLOT(at))) continue;
        if (!CanTributeCard(at, 2, (u8)location)) continue;
        switch (card_number_to_id[LOCATION_U8_CARD(at).card]) {
            case CARD_X_HEAD_CANNON:
                found |= 1;
                summon->materials[0] = AI_MATERIAL(at, ZONE_REMOVED);
                break;
            case CARD_Y_DRAGON_HEAD:
                found |= 2;
                summon->materials[1] = AI_MATERIAL(at, ZONE_REMOVED);
                break;
            case CARD_Z_METAL_TANK:
                found |= 4;
                summon->materials[2] = AI_MATERIAL(at, ZONE_REMOVED);
                break;
        }
    }
    switch (card_number_to_id[LOCATION_CARD((u8)location).card]) {
        case CARD_XY_DRAGON_CANNON:
            if ((found & 3) == 3) {
                summon->material_count = 2;
                return 1;
            }
            break;
        case CARD_XZ_TANK_CANNON:
            if ((found & 5) == 5) {
                summon->materials[1] = summon->materials[2];
                summon->material_count = 2;
                return 1;
            }
            break;
        case CARD_YZ_TANK_DRAGON:
            if ((found & 6) == 6) {
                summon->materials[0] = summon->materials[2];
                summon->material_count = 2;
                return 1;
            }
            break;
        case CARD_XYZ_DRAGON_CANNON:
            if (found == 7) {
                summon->material_count = 3;
                return 1;
            }
            break;
    }
    return 0;
}
