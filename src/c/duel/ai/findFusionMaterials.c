#include "global.h"
#include "structs/AiSummon.h"

s32 ListFusionMaterials(u32 player, u32 monster, u8 *list);
u32 MatchFusionMaterial(u32 at, u32 monster, u32 found);

/* chooses the materials with which the AI summons the Fusion Monster at `monster`; 0 if it has not got them.
   The Fusion Spell plays no part */
s32 FindFusionMaterials(u8 monster, struct AiSummon *summon, u32 spell) {
    u8 materials[16];
    s32 all = ListFusionMaterials(1, monster, materials);
    s32 count = 0;

    if (all > 0) {
        u32 found = 0;
        s32 i;
        for (i = 0; i < all; i++) {
            u32 material = MatchFusionMaterial(materials[i], monster, found);
            if (!(material & found)) {
                found |= material;
                summon->materials[count] = materials[i];
                count++;
            }
        }
        summon->material_count = count;
        return 1;
    }
    return 0;
}
