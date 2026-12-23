#include "global.h"
#include "structs/SaveData.h"
#include "structs/TimedDuelScreen.h"

void FastClearMemory(void *dst, u32 size);
u16 F_080E9738(u16 puzzle);

/* counts the puzzles solved per level */
void F_080E9768(void) {
    s32 i;

    FastClearMemory(TimedDuelScreen.solved, sizeof(TimedDuelScreen.solved));
    for (i = 0; i < 68; i++)
        if (SaveData.puzzles[i].won) TimedDuelScreen.solved[F_080E9738(i)]++;
}
