#include "global.h"
#include "structs/DuelState.h"
void F_0809A4B4(void);
void F_080061E8(void) {
    u32 mask = 0x0F;
    FastClearMemory(&DuelState, sizeof(DuelState));
    ((u8 *)&DuelState)[0] &= ~mask;
    F_0809A4B4();
}
