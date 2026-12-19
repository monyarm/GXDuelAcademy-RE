#include "global.h"
#include "structs/SaveData.h"

s32 F_0808BB60(void) {
    s32 v0;
    F_0808973C();
    if (F_080E25BC(SaveData.unk_0_3 + 1) == 0) {
        v0 = 0;
    } else {
        BgResetOffsets();
        *(u16 *)(128 << 19) = 0;
        v0 = 1;
    }
    return v0;
}
