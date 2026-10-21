#include "global.h"

extern u16 lesson_chapter_start[];

s32 F_080E971C(u16 a0, u16 a1) {
    return (u16)(lesson_chapter_start[a0] + a1);
}
