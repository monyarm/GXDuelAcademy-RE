#include "global.h"
#include "structs/SysState.h"

void BgResetHorizontalOffsets(void) {
    REG_BG0HOFS = 0;
    REG_BG1HOFS = 0;
    REG_BG2HOFS = 0;
    REG_BG3HOFS = 0;
}

extern u8 SysState_[] asm("SysState");

void F_080E2584(void);

void FadeScreenToBlack(void);

typedef struct
{
    u32 w0;
    u32 w1;
} Ent;

extern Ent *UnkRam_030001FC;

void F_080E2B98(s32 start, s32 end);
