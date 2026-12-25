#include "global.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/PackOpening.h"

void AddOamEntry8bpp(u32 position, u16, u16);

/* with its glow until that has played */
void DrawOpenedPackCard(u16 x, u16 y, u16 index) {
    u16 palette;
    u32 tile = (index << 23) + 0x1000000;

    if (!PackOpening.glows[index].ended) {
        ObjAnimeDraw(&PackOpening.glows[index], POSITION(x, y), 0, 1);
        ObjAnimeUpdate(&PackOpening.glows[index]);
    }
    AddOamEntry8bpp(POSITION(x + 4, y + 12), OBJ_32x32, tile >> 17 | 0x800);
    palette = index * 3 + 1;
    AddOamEntry(POSITION(x, y), OBJ_64x64, palette << 12 >> 0 | 0x802);
}
