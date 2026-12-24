#include "global.h"
#include "structs/Sprite.h"

extern struct
{
    void *unk_0;
    void *unk_4[7];
    u16 unk_20;
    u16 unk_22; /* of unk_4 in use */
} MapBand;

void F_080ED298(void) {
    u32 i;

    FreeSprite(MapBand.unk_0);
    for (i = 0; i < MapBand.unk_22; i++) FreeSprite(MapBand.unk_4[i]);
    REG_WINOUT = 0x3F1F;
    MapBand.unk_20 = 30;
}
