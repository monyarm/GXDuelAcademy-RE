#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

void F_08001DCC(u32, u32, u32);
void CallsFastClearMemory(void *dst, u32 size);

void InteractionStateAllocInit(struct Unk1DC *screen, u32 b, u32 c, u32 d) {
    SysState.unk_1DC = screen;
    F_08001DCC(0, 0x1E0, 128);
    CallsFastClearMemory(screen, sizeof(struct Unk1DC));
    screen->unk_12 = 300;
    screen->unk_14 = 300;
    screen->unk_1C = d;
    screen->unk_540 = c;
}
