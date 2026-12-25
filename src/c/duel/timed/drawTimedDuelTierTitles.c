#include "global.h"
#include "structs/TextState.h"
#include "strings/system_string.h"
#include "game/text.h"

void DrawTimedDuelTierTitles(void) {
    char text[512];
    s32 i;
    TextState.pixels_4bpp = 1;
    for (i = 0; i <= 4; i++) {
        TextState.large = 1;
        InitTextCanvas(32, 2);
        PutNumberInText(text, str_timed_duel_level_6_d_7, i + 1, 0, 1);
        DrawText(24, 3, 15, text);
        DrawText(24, 2, 1, text);
        CopyTextToBg(BG_TILE_ADDRESS(1, 0x5A + i * 64), 0);
    }
    TextState.pixels_4bpp = 0;
}
