#include "global.h"
#include "structs/Unk1DC.h"

extern struct
{
    void *unk_0;
    struct ObjWindowPiece *unk_4[7];
    u16 unk_20;
    u16 unk_22; /* of unk_4 in use */
} UnkRam_03002F10;

void F_080ED20C(void) {
    u32 i;

    for (i = 0; i < UnkRam_03002F10.unk_22; i++) UnkRam_03002F10.unk_4[i]->flags &= ~0x300;
    UnkRam_03002F10.unk_20 = 30;
}
