#include "global.h"
#include "structs/SaveData.h"
u16 GetFlag(u32 flag);
void SetFlag(u32 flag);
s32 GetDuelStatByType(u32 duelists, u32 stat);
u16 F_080E95A4(void);

/* 1 the first time the player has beaten everybody (flag 80), and once more
   when they have beaten the others and won every timed duel too (flag 81) */
s32 UpdatePuzzleUnlocks(void) {
    s32 i;

    if (GetFlag(81)) return 0;
    if (GetFlag(80)) {
        if (GetDuelStatByType(5, 0) == -GetDuelStatByType(5, 6)) return 0;
        for (i = 0; i <= 60; i++) {
            if (!SaveData.puzzles[i].won) return 0;
        }
        SetFlag(81);
        return 1;
    }
    if (GetDuelStatByType(4, 0) == -GetDuelStatByType(4, 6)) return 0;
    if (!F_080E95A4()) return 0;
    SetFlag(80);
    return 1;
}
