#include "global.h"

extern u16 lesson_chapter_start[];

u16 GetPuzzleId(u16 level, u16 number) {
    return lesson_chapter_start[level] + number;
}
