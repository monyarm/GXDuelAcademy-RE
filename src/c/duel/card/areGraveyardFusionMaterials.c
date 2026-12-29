#include "global.h"

s32 CheckFusionMaterials(s32 player, u32 monster, u8 *cards, s32 count, u32 exact);

/* whether the cards the player chose, on the field or in the Graveyard, are exactly the materials of the monster */
u16 AreGraveyardFusionMaterials(u8 monster, u8 *materials, s32 count) {
    return CheckFusionMaterials(0, monster, materials, count, 1);
}
