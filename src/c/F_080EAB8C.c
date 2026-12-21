#include "global.h"
#include "structs/ScreenWork.h"
#include "structs/TimedDuelScreen.h"

void ObjAnimeSetAnim(s32, s32, s32);
void ObjAnimeDraw(s32, s32, s32, s32);

extern u8 UnkRam_0202B038[];

void F_080EAB8C(u32 arg0) {
    u32 x;
    u32 a;
    u32 b;

    x = arg0 << 16;
    a = (x & 0x30000) >> 16;
    b = x >> 18;
    ObjAnimeSetAnim(((u32)&UnkRam_0202B038), 1, 0);
    ObjAnimeDraw(((u32)&UnkRam_0202B038), ((a * 7 + 1) << 3) | ((b * 3 + 6) << 19), 0, 2);
}
