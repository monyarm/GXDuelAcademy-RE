#include "global.h"

extern u16 lesson_chapter_start[];

u32 GetPuzzleLevel(u16 a0) {
    s32 i;
    for (i = 0; i <= 10; i++) {
        if (a0 < lesson_chapter_start[i + 1]) return (u16)i;
    }
    return 0;
}
