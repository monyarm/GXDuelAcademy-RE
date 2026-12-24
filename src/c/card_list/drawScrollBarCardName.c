#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"
void DrawScrollBarCardName(u16 card) {
    const char *name = CardName(card);

    TextState.pixels_4bpp = 1;
    TextState.large = 0;
    InitTextCanvas(4, 2);
    DrawTextClipped(1, 3, TEXT_OUTLINE | TEXT_DARK_GRAY, name);
    DrawTextClipped(1, 3, TEXT_WHITE, name);
    CopyTextToBg((u8 *)&OBJ_VRAM + 0x1400, 0);
    TextState.pixels_4bpp = 0;
}
