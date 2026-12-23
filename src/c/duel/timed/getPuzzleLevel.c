#include "global.h"

extern u16 lesson_chapter_start[];

/* the level a puzzle belongs to */
u32 GetPuzzleLevel(u16 puzzle) {
    s32 level;

    for (level = 0; level < 11; level++) {
        if (puzzle < lesson_chapter_start[level + 1]) return (u16)level;
    }
    return 0;
}
