#include "global.h"
#include "game/duel.h"
#include "structs/AiWork.h"

void UpdateAiBestMonsters(void);
u32 FindBestAiHandMonster(u32, u32, u32 kind);
u32 FindWeakestAiHandMonster(u32, u32, u32 kind);
void JustReturnsToo(void);

/* the first location found for one of three kinds, LOCATION_NONE for none */
u32 FindAiTargetOfThreeKinds(void) {
    s32 i = 0;

    UpdateAiBestMonsters();
    for (;; i++) {
        u32 found, kind;
        s32 ok = 1;

        switch (i) {
            case 0:
                kind = 1;
                break;
            case 1:
                kind = 2;
                break;
            case 2:
                kind = 3;
                break;
            default:
                return LOCATION_NONE;
        }
        found = FindBestAiHandMonster(1, 1, kind);
        if ((u16)found == LOCATION_NONE) ok = 0;
        if (HIGH_HALF(AiWork.best_attacker[0]) > HIGH_HALF(found))
            found = FindWeakestAiHandMonster(1, 1, kind);
        kind = (u16)found;
        if (kind == LOCATION_NONE) {
            ok = 0;
            JustReturnsToo();
        }
        if (ok) return kind;
    }
}
