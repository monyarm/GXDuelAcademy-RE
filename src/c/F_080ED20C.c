#include "global.h"
#include "structs/Unk1DC.h"

extern struct
{
    void *unk_0;
    struct ObjWindowPiece *unk_4[7];
    u16 unk_20;
    u16 unk_22; /* of unk_4 in use */
} MapBand;

void F_080ED20C(void) {
    u32 i;

    for (i = 0; i < MapBand.unk_22; i++) MapBand.unk_4[i]->flags &= ~0x300;
    MapBand.unk_20 = 30;
}
