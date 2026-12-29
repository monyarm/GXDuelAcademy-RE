#include "global.h"
#include "flags.h"
#include "structs/SaveData.h"
u16 GetFlag(enum Flag flag);
void SetFlag(enum Flag flag);
s32 GetDuelStatByType(u32 duelists, enum DuelStat stat);
u16 HasWonFirst50Puzzles(void);

/* 1 the first time the player has beaten everybody (flag 80), and once more
   when they have beaten the others and won every timed duel too (flag 81) */
s32 UpdatePuzzleUnlocks(void) {
    s32 i;

    if (GetFlag(FLAG_ALL_TUTORIALS)) return 0;
    if (GetFlag(FLAG_MORE_TUTORIALS)) {
        if (GetDuelStatByType(5, DUEL_STAT_UNUSED_A) == -GetDuelStatByType(5, DUEL_STAT_DUELS)) return 0;
        for (i = 0; i <= 60; i++) {
            if (!SaveData.puzzles[i].won) return 0;
        }
        SetFlag(FLAG_ALL_TUTORIALS);
        return 1;
    }
    if (GetDuelStatByType(4, DUEL_STAT_UNUSED_A) == -GetDuelStatByType(4, DUEL_STAT_DUELS)) return 0;
    if (!HasWonFirst50Puzzles()) return 0;
    SetFlag(FLAG_MORE_TUTORIALS);
    return 1;
}
