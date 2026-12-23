#include "global.h"
#include "characters.h"
#include "packs.h"
#include "structs/SaveData.h"

s32 GetDuelStatByType(u32 character, u32 kind);
u16 GetFlag(u32 flag);

/* 1 once a pack that is not sold from the start can be bought */
s32 IsPackUnlocked(u16 pack) {
    switch (pack) {
        case PACK_THE_HERO:
            if (GetFlag(5)) return 1;
            break;
        case PACK_LIVE_VEHICLES:
            if (GetDuelStatByType(CHARACTER_SYRUS, 1) > 9) return 1;
            break;
        case PACK_RESIDENTS_OF_THE_SEA:
            if (GetFlag(69)) return 1;
            break;
        case PACK_FAIRY_DANCE:
            if (GetFlag(13)) return 1;
            break;
        case PACK_INSECTS_NEST:
            if (GetFlag(23)) return 1;
            break;
        case PACK_DRAGONS_IN_FLIGHT:
            if (GetDuelStatByType(CHARACTER_BASTION, 1) > 9) return 1;
            break;
        case PACK_BEASTS_IN_FIGHT:
            if (GetFlag(67)) return 1;
            break;
        case PACK_BE_QUICK:
            if (SaveData.puzzles[64].won && SaveData.puzzles[65].won && SaveData.puzzles[66].won &&
                SaveData.puzzles[67].won)
                return 1;
            break;
        case PACK_SPECIAL_WAYS:
            if (GetDuelStatByType(CHARACTER_SARTYR, 0) + GetDuelStatByType(CHARACTER_SARTYR, 6) != 0)
                return 1;
            break;
        case PACK_INVITATION_TO_THE_DARK:
            if (GetDuelStatByType(CHARACTER_SHADOW_DUELIST, 0) +
                    GetDuelStatByType(CHARACTER_SHADOW_DUELIST, 6) !=
                0)
                return 1;
            break;
        case PACK_PYROGEN:
            if (GetFlag(70)) return 1;
            break;
        case PACK_THE_WARRIORS:
            if (GetDuelStatByType(CHARACTER_GERARD, 0) + GetDuelStatByType(CHARACTER_GERARD, 6) != 0)
                return 1;
            break;
        case PACK_THE_MACHINES:
            if (GetFlag(7)) return 1;
            break;
        case PACK_SPELLCASTERS_DANCE:
            if (GetFlag(66)) return 1;
            break;
    }
    return 0;
}
