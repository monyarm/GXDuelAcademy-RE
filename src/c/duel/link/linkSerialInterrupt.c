#include "global.h"
#include "structs/LinkState.h"

/* the serial interrupt of the link: takes the two halfwords received and sends the next one of the packet */
void LinkSerialInterrupt(void) {
    u16 *received = (u16 *)&LinkState.unk_404;

    *(u64 *)received = *(u64 *)&REG_SIODATA32;
    if (received[0] == 0xFEFE && LinkState.unk_34C > 9) {
        LinkState.unk_34C = -3;
    } else if (LinkState.unk_34C >= 0) {
        for (LinkState.unk_41C = 0; LinkState.unk_41C <= 1; LinkState.unk_41C++)
            LinkState.unk_350[LinkState.unk_41C][LinkState.unk_34C] =
                ((u16 *)&LinkState.unk_404)[LinkState.unk_41C];
        if (LinkState.unk_34C == 9) {
            LinkState.unk_40C = LinkState.unk_354;
            LinkState.unk_354 = LinkState.unk_350;
            LinkState.unk_350 = LinkState.unk_40C;
            LinkState.unk_341 = 1;
        }
    }
    if (LinkState.unk_34C <= 10) LinkState.unk_34C++;
    if (LinkState.unk_33E) REG_TM3CNT_H = 0;
    if (LinkState.unk_34C <= 9) {
        if (LinkState.unk_34C >= 0) {
            vu16 *control = &REG_SIOCNT;

            control[1] = ((u16 *)&LinkState.packet)[LinkState.unk_34C];
        }
        if (LinkState.unk_33E) {
            REG_SIOCNT |= 0x80;
            REG_TM3CNT_H = 0xC0;
        }
    }
}
