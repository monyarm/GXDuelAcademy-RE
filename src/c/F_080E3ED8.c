#include "global.h"
#include "structs/SysState.h"

void F_080E3ED8(u32 a0) {
    s32 v0;
    v0 = *((u16 *)&REG_DISPCNT);
    CallsFastClearMemory(&(*((u8(*)[])(u32)&OBJ_PLTT)), 128 << 2);
    switch (FIELD(v0, 0, 3)) {
        case 0:

        case 1:

        case 2:
            CallsFastClearMemory(&(*((u8(*)[])(u32)&OBJ_VRAM)), 128 << 8);
            break;

        case 3:

        case 4:
            CallsFastClearMemory(((u32)(&(*((u8(*)[])(u32)&OBJ_VRAM)))) + 16384, 128 << 7);
            break;

        case 5:
            CallsFastClearMemory(((u32)(&(*((u8(*)[])(u32)&OBJ_VRAM)))) + 16384, 128 << 7);
            break;
    }

    if (a0 != 0) {
        v0 = 222;
        *((s32 *)(((u32)(&SysState)) + (v0 << 1))) = a0;
    }
    F_080E2BF4();
    return;
}
