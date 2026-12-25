#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"

extern const char *const lesson_titles[];

/* each 2 rows of tiles */
void DrawPuzzleLevelTitles(void) {
    s32 i;

    TextState.pixels_4bpp = 1;
    for (i = 0; i <= 10; i++) {
        TextState.large = 1;
        InitTextCanvas(32, 2);
        {
            const char *const *titles = lesson_titles + 1;

            DrawText(24, 3, 15, titles[i]);
            DrawText(24, 2, 1, titles[i]);
        }
        CopyTextToBg(BG_TILE_ADDRESS(1, 0x5A + i * 64), 0);
    }
    TextState.pixels_4bpp = 0;
}
