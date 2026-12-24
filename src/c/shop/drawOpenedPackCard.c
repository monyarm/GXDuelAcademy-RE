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
        ObjAnimeDraw(&PackOpening.glows[index], x | y << 16, 0, 1);
        ObjAnimeUpdate(&PackOpening.glows[index]);
    }
    AddOamEntry8bpp((x + 4) | (y + 12) << 16, 128, tile >> 17 | 0x800);
    palette = index * 3 + 1;
    AddOamEntry(x | y << 16, OBJ_64x64, palette << 12 >> 0 | 0x802);
}
