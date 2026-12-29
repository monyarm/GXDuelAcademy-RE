#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/AiSummon.h"
#include "structs/DuelField.h"

extern const u16 card_number_to_id[];

u16 CanTributeCard(u32 location, enum TributeFor tribute_for, u32 source);

/* finds the monsters on the AI's field to remove from play for XYZ-Dragon Cannon and its like, the card at
   `location`; 1 if all are there */
u32 FindUnionFusionMaterials(u16 location, struct AiSummon *summon) {
    u32 found = 0;
    s32 i;
    u8 at;

    SWITCH_CARDS_IN_ZONES_IF(i, at, 1, ZONE_MONSTER, ZONE_MONSTER + 4,
                             CanTributeCard(at, TRIBUTE_FOR_SPECIAL_SUMMON, (u8)location)) {
        AI_MATERIAL_CASE(CARD_X_HEAD_CANNON, 0, at, ZONE_REMOVED)
        AI_MATERIAL_CASE(CARD_Y_DRAGON_HEAD, 1, at, ZONE_REMOVED)
        AI_MATERIAL_CASE(CARD_Z_METAL_TANK, 2, at, ZONE_REMOVED)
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
