#include "global.h"
#include "structs/LinkState.h"

void F_080DDA44(void) {
    if (LinkState.unk_33F && LinkState.unk_344) {
        u32 data;
        vu16 *sio = &REG_SIOCNT;

        data = 0xFEFE;
        sio[1] = data;
        sio[0] |= 0x80;
        REG_TM3CNT_H = 0xC0;
    }
}
