#include "global.h"
#include "game/gfx.h"
#include "structs/ScreenWork.h"

void AddFlippedOamEntry(u32 position, u16 shape, u16 tile, u16 flip);

extern struct
{
    u8 unk_0[0x10];
    u16 unk_10;
} UnkWork asm("ScreenWork");
#define WORK (&UnkWork)

/* draws the password screen's box sliding in from above and below; frame of `frames` */
void DrawPasswordBox(u16 frame, u16 frames) {
    u16 rise;
    s32 open = 0;

    if (frame >= frames) {
        rise = 24;
        if ((WORK->unk_10 & 0xF20) == 0x120) open = 1;
    } else {
        rise = frame * 24 / frames;
    }
    AddOamEntry(POSITION(502, (rise + 232) % 256), OBJ_64x32, OBJ_TILE(0x98, 1, 8));
    AddFlippedOamEntry(POSITION(53, (rise + 232) % 256), OBJ_64x32, OBJ_TILE(0x98, 1, 8), 0x1000);
    if (open) {
        AddFlippedOamEntry(POSITION(502, 144), OBJ_32x16, OBJ_TILE(0x98, 1, 8), 0x2000);
        AddFlippedOamEntry(POSITION(22, 144), OBJ_32x16, OBJ_TILE(0x9C, 1, 8), 0x2000);
        AddFlippedOamEntry(POSITION(53, 144), OBJ_32x16, OBJ_TILE(0x9C, 1, 8), 0x3000);
        AddFlippedOamEntry(POSITION(85, 144), OBJ_32x16, OBJ_TILE(0x98, 1, 8), 0x3000);
    } else {
        AddFlippedOamEntry(POSITION(502, 152 - rise), OBJ_64x32, OBJ_TILE(0x98, 1, 8), 0x2000);
        AddFlippedOamEntry(POSITION(53, 152 - rise), OBJ_64x32, OBJ_TILE(0x98, 1, 8), 0x3000);
    }
}
