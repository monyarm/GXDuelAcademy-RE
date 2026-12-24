#include "global.h"
#include "structs/SysState.h"

void ExamVBlank(void) {
    s32 v0;
    s32 w0;
    w0 = 238 << 1;
    v0 = *(s32 *)((u32)&SysState + w0);
    if ((1 & *(u8 *)(v0 + 1348)) != 0) UploadLayers();
    REG_BG0HOFS = *(u16 *)(v0 + 82);
    REG_BG0VOFS = *(u16 *)(v0 + 84);
    return;
}
