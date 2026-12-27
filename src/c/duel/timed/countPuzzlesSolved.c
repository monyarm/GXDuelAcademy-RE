#include "global.h"
#include "structs/SaveData.h"
#include "structs/TimedDuelScreen.h"

void FastClearMemory(void *dst, u32 size);
u16 GetPuzzleLevel(u16 puzzle);

/* per level */
void CountPuzzlesSolved(void) {
    s32 i;

    FastClearMemory(TimedDuelScreen.solved, sizeof(TimedDuelScreen.solved));
    for (i = 0; i < PUZZLE_COUNT; i++)
        if (SaveData.puzzles[i].won) TimedDuelScreen.solved[GetPuzzleLevel(i)]++;
}
