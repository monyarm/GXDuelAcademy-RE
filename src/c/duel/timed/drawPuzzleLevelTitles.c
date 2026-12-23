#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"

extern const char *const lesson_titles[];

/* the titles of the lessons, each 2 rows of tiles */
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
        CopyTextToBg((u8 *)&VRAM + 0x4B40 + i * 0x800, 0);
    }
    TextState.pixels_4bpp = 0;
}
