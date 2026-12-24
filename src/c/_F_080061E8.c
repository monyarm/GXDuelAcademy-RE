#include "global.h"
#include "structs/DuelState.h"
void InitDuelFieldDisplay(void);
void F_080061E8(void) {
    u32 mask = 0x0F;
    FastClearMemory(&DuelState, sizeof(DuelState));
    ((u8 *)&DuelState)[0] &= ~mask;
    InitDuelFieldDisplay();
}
