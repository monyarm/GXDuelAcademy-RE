#include "global.h"
#include "flags.h"
#include "packs.h"
#include "structs/SaveData.h"
u16 GetFlag(u32 flag);
u32 GetOwnedShareOfPack(u32 pack); /* how much of a pack the player has, in tenths of a percent */

/* 1 once an expert or special pack is for sale: at rank 8, for changing the dorm, for owning 90% of a simpler pack */
s32 IsExpertPackForSale(u16 pack) {
    switch (pack) {
        case PACK_EXPERT_I:
        case PACK_EXPERT_II:
        case PACK_EXPERT_III:
        case PACK_EXPERT_IV:
            if (SaveData.player.rank <= 7u) return 1;
            break;
        case PACK_POWER_DESTRUCTIONS:
            if (GetFlag(FLAG_MOVED_TO_OBELISK)) return 1;
            if (GetFlag(FLAG_MOVED_TO_RA)) return 1;
            break;
        case PACK_EFFECT_MONSTERS_SPECIAL:
            if (GetFlag(FLAG_MOVED_TO_OBELISK) && GetFlag(FLAG_MOVED_TO_RA)) return 1;
            break;
        case PACK_MASTER_FUSIONS:
            if ((u16)GetOwnedShareOfPack(PACK_FUSIONS) >= 900) return 1;
            break;
        case PACK_SPELL_SPECIAL_1:
            if ((u16)GetOwnedShareOfPack(PACK_SPELL_COLLECTION_1) >= 900) return 1;
            break;
        case PACK_SPELL_SPECIAL_2:
            if ((u16)GetOwnedShareOfPack(PACK_SPELL_COLLECTION_2) >= 900) return 1;
            break;
        case PACK_TRAP_SPECIAL_1:
            if ((u16)GetOwnedShareOfPack(PACK_TRAP_COLLECTION_1) >= 900) return 1;
            break;
        case PACK_TRAP_SPECIAL_2:
            if ((u16)GetOwnedShareOfPack(PACK_TRAP_COLLECTION_2) >= 900) return 1;
            break;
    }
    return 0;
}
