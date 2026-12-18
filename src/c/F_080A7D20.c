#include "global.h"
#include "structs/SysState.h"

void F_080A7D20(void) {
    s32 v0;
    s32 w0;
    w0 = 238 << 1;
    v0 = *(s32 *)((u32)&SysState + w0);
    if ((1 & *(u8 *)(v0 + 1348)) != 0) F_08001F60();
    *(u16 *)67108880 = *(u16 *)(v0 + 82);
    *(u16 *)67108882 = *(u16 *)(v0 + 84);
    return;
}
