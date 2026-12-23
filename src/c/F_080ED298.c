#include "global.h"

void F_080A8164(void *);

extern struct
{
    void *unk_0;
    void *unk_4[7];
    u16 unk_20;
    u16 unk_22; /* of unk_4 in use */
} UnkRam_03002F10;

void F_080ED298(void) {
    u32 i;

    F_080A8164(UnkRam_03002F10.unk_0);
    for (i = 0; i < UnkRam_03002F10.unk_22; i++) F_080A8164(UnkRam_03002F10.unk_4[i]);
    REG_WINOUT = 0x3F1F;
    UnkRam_03002F10.unk_20 = 30;
}
