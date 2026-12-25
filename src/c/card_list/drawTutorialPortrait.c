#include "global.h"
#include "game/gfx.h"

void AddOamEntry8bpp(u32 position, u32 attr, u16 tile);
void DrawTutorialTextFrame(void);

void DrawTutorialPortrait(void) {
    AddOamEntry8bpp(SCREEN_POSITION(16, 40), OBJ_64x64, OBJ_TILE(0x90, 1, 0));
    DrawTutorialTextFrame();
}
