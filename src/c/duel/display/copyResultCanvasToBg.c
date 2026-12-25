#include "global.h"
#include "structs/TextState.h"
#include "game/bg.h"
#include "game/text.h"

void CopyResultCanvasToBg(void) {
    FillTileRect(BG_MAP_CELL(2, 1, 0), 1, 26, 26);
    CopyTextToBg(BG_TILE_ADDRESS(2, 1), 0);
    TextState.pixels_4bpp = 0;
}
