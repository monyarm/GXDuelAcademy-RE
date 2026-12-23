#include "global.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "structs/SaveData.h"
#include "structs/TextState.h"

void InitTextCanvas(s32 width, s32 height) {
    TextState.width = width;
    TextState.height = height;
    TextState.wrap = 0;
    TextState.line_gap = 0;
    TextState.tiles_8bpp = 0;
    TextState.clip = 0;
    TextState.wrap_width = TextState.width * 8;
    TextState.wrap_height = TextState.height * 8;
    if (TextState.pixels) {
        u8 *row = TextState.pixels;
        s32 i;

        for (i = 0; i < height; i++) {
            FastClearMemory(row, width * 64);
            row += width * 64;
        }
    }
#ifdef REGION_JP
    TextState.ascii = SaveData.cards[0].unk_0_0 != 0;
#else
    TextState.ascii = !IS_JAPANESE_ROM();
#endif
    SELECT_FONT_GLYPHS();
}
