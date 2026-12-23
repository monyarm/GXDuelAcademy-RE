#include "global.h"

extern u16 lesson_chapter_start[];

s32 CountPuzzlesInLevel(u16 a0) {
    return (u16)(lesson_chapter_start[a0 + 1] - lesson_chapter_start[a0]);
}
