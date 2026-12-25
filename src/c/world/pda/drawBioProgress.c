#include "global.h"
#include "game/gfx.h"

void UpdateLayers(void);
void SetLayerAnim(u32, u32, u32);

/* the bar under the bio's portrait: `done` of `all` on 72 pixels */
void DrawBioProgress(u16 done, u16 all) {
    u16 width = done * 72 / all;
    s32 i;

    for (i = 0; i < width / 8; i++) AddOamEntry(POSITION(i * 8 + 24, 112), OBJ_8x8, OBJ_TILE(0x31F, 0, 9));
    if (width & 7) AddOamEntry(POSITION(i * 8 + 24, 112), OBJ_8x8, (width & 7) + 0x931F);
}

void F_080C22A4(void) {
    UpdateLayers();
    SetLayerAnim(0, 6, 1);
}
