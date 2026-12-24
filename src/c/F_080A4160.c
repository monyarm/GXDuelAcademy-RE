#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

void FreeSprite(void *);
void CallsFastClearMemory(void *dst, u32 size);

void F_080A4160(void) {
    struct Unk1DC *screen = SysState.unk_1DC;
    u32 i;
    void *map = (u8 *)&VRAM + 0x7800;

    REG_DISPCNT &= ~DISPCNT_BG2;
    CallsFastClearMemory(map, 0x800);
    for (i = 0; i < 2; i++) FreeSprite(screen->arrows[i]);
}
