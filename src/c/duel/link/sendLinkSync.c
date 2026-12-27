#include "global.h"
#include "structs/LinkState.h"

void SendLinkSync(void) {
    if (LinkState.step && LinkState.unk_344[0]) {
        u32 data;
        vu16 *sio = &REG_SIOCNT;

        data = 0xFEFE;
        sio[1] = data;
        sio[0] |= 0x80;
        REG_TM3CNT_H = 0xC0;
    }
}
