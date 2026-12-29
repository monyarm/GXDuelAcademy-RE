#include "global.h"
#include "game/duel.h"
#include "structs/AiSummon.h"
#include "structs/AiWork.h"

void UpdateAiBestMonsters(void);
u32 FindBestAiHandMonster(u32 player, u32 by_defense, u32 levels);
u32 FindWeakestAiHandMonster(u32 player, u32 by_defense, u32 levels);
void JustReturnsToo(void);

/* the monster in the AI's hand to Normal Summon or Set, those without Tributes first: the one with the highest DEF, or
   the one with the lowest if even that is less than the ATK of the player's best attacker. LOCATION_NONE for none */
u32 ChooseAiNormalSummon(void) {
    s32 i = 0;

    UpdateAiBestMonsters();
    for (;; i++) {
        u32 found, levels, location;
        s32 ok = 1;

        switch (i) {
            case 0:
                levels = AI_LEVELS_1_TO_4;
                break;
            case 1:
                levels = AI_LEVELS_5_AND_6;
                break;
            case 2:
                levels = AI_LEVELS_ALL;
                break;
            default:
                return LOCATION_NONE;
        }
        found = FindBestAiHandMonster(1, 1, levels);
        if (LOW_HALF(found) == LOCATION_NONE) ok = 0;
        if (HIGH_HALF(AiWork.best_attacker[0]) > HIGH_HALF(found))
            found = FindWeakestAiHandMonster(1, 1, levels);
        location = LOW_HALF(found);
        if (location == LOCATION_NONE) {
            ok = 0;
            JustReturnsToo();
        }
        if (ok) return location;
    }
}
