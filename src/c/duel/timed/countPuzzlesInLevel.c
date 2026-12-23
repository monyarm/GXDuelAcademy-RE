#include "global.h"

extern u16 lesson_chapter_start[];

u16 CountPuzzlesInLevel(u16 level) {
    return lesson_chapter_start[level + 1] - lesson_chapter_start[level];
}
