#include "global.h"
#include "structs/SysState.h"

typedef struct
{
    u8 pad0[0x172];
    u16 f172;
    u8 pad1[0x174 - 0x174];
    u16 f174;
    u8 pad2[0x1BC - 0x176];
    u8 *f1BC;
} SysState_t;

extern SysState_t SysState_ asm("SysState");

void CopyByDma(u32 a0, void *a1, u32 a2);
void HideOamEntries(s32 a0, s32 a1);

void UploadOam(void) {
    if (SysState_.f174 & 1) {
        CopyByDma((u32)&OAM, SysState_.f1BC, 0x400);
        HideOamEntries(0, 0x80);
        SysState_.f1BC[0x401] = 0;
        SysState_.f1BC[0x400] = 0;
    }
}
