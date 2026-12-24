#include "global.h"
#include "game/text.h"
#include "game/credits.h"
#include "structs/EndingScreen.h"
#include "structs/TextState.h"

extern const char *credits_opening[];
void ShowCreditsLines(void);

s32 ShowCreditsOpening(void) {
    s32 x;

    switch (EndingScreen.substep) {
        case 0:
            TextState.large = 0;
            SELECT_FONT_GLYPHS();
            InitTextCanvas(30, 2);
            x = GetTextWidth(credits_opening[0]);
            x = (240 - x) / 2;
            DrawText(x, 2, TEXT_OUTLINE | TEXT_DARK_MAGENTA + 3, credits_opening[0]);
            DrawText(x, 2, TEXT_YELLOW, credits_opening[0]);
            CopyTextToBg(CREDITS_LINE_TILES(EndingScreen.line), 0);
            EndingScreen.line++;
            TextState.large = 1;
            SELECT_FONT_GLYPHS();
            InitTextCanvas(30, 2);
            x = GetTextWidth(credits_opening[1]);
            x = (240 - x) / 2;
            DrawText(x, 2, TEXT_OUTLINE | TEXT_LIGHT_GRAY, credits_opening[1]);
            DrawText(x, 2, TEXT_WHITE, credits_opening[1]);
            CopyTextToBg(CREDITS_LINE_TILES(EndingScreen.line), 0);
            EndingScreen.line++;
            ShowCreditsLines();
            EndingScreen.substep++;
            return 0;
            FADE_CREDITS_CASES
    }
    return 1;
}
