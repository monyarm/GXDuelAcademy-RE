#include "global.h"
#include "structs/TextState.h"
#include "game/bg.h"
#include "game/text.h"

void CopyResultCanvasToBg(void) {
    FillTileRect((u16 *)&VRAM + 0x801, 1, 26, 26);
    CopyTextToBg((u8 *)&VRAM + 0x8020, 0);
    TextState.pixels_4bpp = 0;
}
