#include "global.h"
#include "characters.h"
#include "flags.h"
#include "packs.h"
#include "structs/SaveData.h"

s32 GetDuelStatByType(u32 character, u32 kind);
u16 GetFlag(u32 flag);

/* 1 once a pack that is not sold from the start can be bought */
s32 IsThemePackForSale(u16 pack) {
    switch (pack) {
        case PACK_THE_HERO:
            if (GetFlag(FLAG_SAW_JADENS_NEW_HERO)) return 1;
            break;
        case PACK_LIVE_VEHICLES:
            if (GetDuelStatByType(CHARACTER_SYRUS, DUEL_STAT_WINS) > 9) return 1;
            break;
        case PACK_RESIDENTS_OF_THE_SEA:
            if (GetFlag(FLAG_DUELED_AT_HARBOR)) return 1;
            break;
        case PACK_FAIRY_DANCE:
            if (GetFlag(FLAG_BEAT_OBELISK_QUEENS)) return 1;
            break;
        case PACK_INSECTS_NEST:
            if (GetFlag(FLAG_DAMON_RETURNED)) return 1;
            break;
        case PACK_DRAGONS_IN_FLIGHT:
            if (GetDuelStatByType(CHARACTER_BASTION, DUEL_STAT_WINS) > 9) return 1;
            break;
        case PACK_BEASTS_IN_FIGHT:
            if (GetFlag(FLAG_CHUMLEY_CHEERED_ME_UP)) return 1;
            break;
        case PACK_BE_QUICK:
            if (SaveData.puzzles[64].won && SaveData.puzzles[65].won && SaveData.puzzles[66].won &&
                SaveData.puzzles[67].won)
                return 1;
            break;
        case PACK_SPECIAL_WAYS:
            if (GetDuelStatByType(CHARACTER_SARTYR, DUEL_STAT_UNK_A) +
                    GetDuelStatByType(CHARACTER_SARTYR, DUEL_STAT_DUELS) !=
                0)
                return 1;
            break;
        case PACK_INVITATION_TO_THE_DARK:
            if (GetDuelStatByType(CHARACTER_SHADOW_DUELIST, DUEL_STAT_UNK_A) +
                    GetDuelStatByType(CHARACTER_SHADOW_DUELIST, DUEL_STAT_DUELS) !=
                0)
                return 1;
            break;
        case PACK_PYROGEN:
            if (GetFlag(FLAG_DUELED_AT_VOLCANO)) return 1;
            break;
        case PACK_THE_WARRIORS:
            if (GetDuelStatByType(CHARACTER_GERARD, DUEL_STAT_UNK_A) +
                    GetDuelStatByType(CHARACTER_GERARD, DUEL_STAT_DUELS) !=
                0)
                return 1;
            break;
        case PACK_THE_MACHINES:
            if (GetFlag(FLAG_SAW_POWER_BOND)) return 1;
            break;
        case PACK_SPELLCASTERS_DANCE:
            if (GetFlag(FLAG_BEAT_YUGIS_DECK)) return 1;
            break;
    }
    return 0;
}
