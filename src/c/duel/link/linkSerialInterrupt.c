#include "global.h"
#include "structs/LinkState.h"

/* the serial interrupt of the link: takes the two halfwords received and sends the next one of the packet */
void LinkSerialInterrupt(void) {
    u16 *received = (u16 *)&LinkState.serial_data;

    *(u64 *)received = *(u64 *)&REG_SIODATA32;
    if (received[0] == 0xFEFE && LinkState.position > 9) {
        LinkState.position = -3;
    } else if (LinkState.position >= 0) {
        for (LinkState.player = 0; LinkState.player <= 1; LinkState.player++)
            LinkState.receiving[LinkState.player][LinkState.position] =
                ((u16 *)&LinkState.serial_data)[LinkState.player];
        if (LinkState.position == 9) {
            LinkState.swapped = LinkState.received;
            LinkState.received = LinkState.receiving;
            LinkState.receiving = LinkState.swapped;
            LinkState.has_new_packets = 1;
        }
    }
    if (LinkState.position <= 10) LinkState.position++;
    if (LinkState.leader) REG_TM3CNT_H = 0;
    if (LinkState.position <= 9) {
        if (LinkState.position >= 0) {
            vu16 *control = &REG_SIOCNT;

            control[1] = ((u16 *)&LinkState.packet)[LinkState.position];
        }
        if (LinkState.leader) {
            REG_SIOCNT |= SIOCNT_MULTI_ENABLE;
            REG_TM3CNT_H = 0xC0;
        }
    }
}
