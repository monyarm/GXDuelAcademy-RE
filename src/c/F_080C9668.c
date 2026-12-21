#include "global.h"
#include "structs/TimedDuelScreen.h"

extern u8 UnkRam_0202B024;

void ObjAnimeSetAnim(s32, s32, s32);
void ObjAnimeDraw(s32, s32, s32, s32);

void F_080C9668(s32 arg0) {
    u32 x;
    u32 a;
    u32 b;
    x = arg0 << 16;
    a = (x & 0x30000) >> 16;
    b = x >> 18;
    ObjAnimeSetAnim(((u32)&UnkRam_0202B024), 1, 0);
    ObjAnimeDraw(((u32)&UnkRam_0202B024), ((a * 7 + 1) << 3) | ((b * 3 + 5) << 19), 0, 2);
}

extern u8 TimedDuelScreen_[] asm("TimedDuelScreen");
extern u32 D_097F3540[];
