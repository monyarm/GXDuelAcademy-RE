#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/AiSummon.h"
#include "structs/DuelField.h"

extern const u16 card_number_to_id[];
u16 CanTributeCard(u32 location, u32 kind, u32 except);

/* finds the three monsters on the AI's side to tribute for ordinal 4380, probably Gate Guardian; 1 if all
   are there */
u32 FindGateGuardianMaterials(u16 location, struct AiSummon *summon) {
    u32 found = 0;
    s32 i;

    summon->material_count = 3;
    for (i = 0; i < 5; i++) {
        u32 at = DUEL_FIELD->select.field[1][i];

        if (at == LOCATION_NONE || IS_TOKEN_SLOT_U32(LOCATION_SLOT(at))) continue;
        if (!CanTributeCard(at, 2, (u8)location)) continue;
        switch (card_number_to_id[LOCATION_CARD(at).card]) {
            case CARD_ORD_4377:
                found |= 1;
                summon->materials[0] = AI_MATERIAL(at, ZONE_GRAVEYARD);
                break;
            case CARD_ORD_4378:
                found |= 2;
                summon->materials[1] = AI_MATERIAL(at, ZONE_GRAVEYARD);
                break;
            case CARD_ORD_4379:
                found |= 4;
                summon->materials[2] = AI_MATERIAL(at, ZONE_GRAVEYARD);
                break;
        }
        if (found == 7) return 1;
    }
    return 0;
}
