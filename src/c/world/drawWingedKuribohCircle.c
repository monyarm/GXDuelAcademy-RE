#include "global.h"
#include "game/objanime.h"
#include "structs/EndingScreen.h"

extern const u16 sine_table[];

void DrawObjectOnCircle(s32 radius, s32 n, u8 angle);

void DrawWingedKuribohCircle(u32 angle) {
    s32 radius = -(sine_table[angle] * 64 / 256);
    s32 i;

    for (i = 0; i <= 7; i++) DrawObjectOnCircle(radius, i, angle + 16);
    ObjAnimeUpdate(&EndingScreen.objects[1]);
}
