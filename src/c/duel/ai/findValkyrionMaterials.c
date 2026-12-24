#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/AiSummon.h"
#include "structs/DuelField.h"

extern const u16 card_number_to_id[];

u16 CanTributeCard(u32 location, u32 kind, u32 except);
s32 CountEmptyFieldSlots(u32 player);

static inline s32 HasRoom(u32 player) {
    return CountEmptyFieldSlots(player) > 0;
}

/* finds the three Magnet Warriors to tribute for Valkyrion in the AI's hand, then on its field; 1 if all are
   there */
u32 FindValkyrionMaterials(u16 location, struct AiSummon *summon) {
    s32 has_room;
    u32 found;
    s32 i;

    has_room = HasRoom(0);
    found = 0;
    summon->material_count = 3;
    for (i = 0; i < Duelist[1].hand_count; i++) {
        u32 at = Duelist[1].hand[i];

        switch (card_number_to_id[LOCATION_U8_CARD(at).card]) {
            case CARD_ALPHA_THE_MAGNET_WARRIOR:
                found |= 1;
                summon->materials[0] = AI_MATERIAL(at, ZONE_GRAVEYARD);
                break;
            case CARD_BETA_THE_MAGNET_WARRIOR:
                found |= 2;
                summon->materials[1] = AI_MATERIAL(at, ZONE_GRAVEYARD);
                break;
            case CARD_GAMMA_THE_MAGNET_WARRIOR:
                found |= 4;
                summon->materials[2] = AI_MATERIAL(at, ZONE_GRAVEYARD);
                break;
        }
    }
    if (found == 7 && has_room) return 1;
    for (i = 0; i < 5; i++) {
        u32 at = DUEL_FIELD->select.field[1][i];

        if (at == LOCATION_NONE || IS_TOKEN_SLOT_U32(LOCATION_SLOT(at))) continue;
        if (!CanTributeCard(at, 2, (u8)location)) continue;
        switch (card_number_to_id[LOCATION_U8_CARD(at).card]) {
            case CARD_ALPHA_THE_MAGNET_WARRIOR:
                if (!(found & 1)) {
                    found |= 1;
                    summon->materials[0] = AI_MATERIAL(at, ZONE_GRAVEYARD);
                }
                break;
            case CARD_BETA_THE_MAGNET_WARRIOR:
                if (!(found & 1)) {
                    found |= 2;
                    summon->materials[1] = AI_MATERIAL(at, ZONE_GRAVEYARD);
                }
                break;
            case CARD_GAMMA_THE_MAGNET_WARRIOR:
                if (!(found & 1)) {
                    found |= 4;
                    summon->materials[2] = AI_MATERIAL(at, ZONE_GRAVEYARD);
                }
                break;
        }
        if (found == 7) return 1;
    }
    return 0;
}
