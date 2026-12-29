#include "global.h"
#include "game/text.h"
#include "game/credits.h"
#include "structs/EndingScreen.h"
#include "structs/TextState.h"

extern const char *const *const credits_roll0[];
extern const char blank_string[];
void DrawEndingTextRow(s32 y, s32 row, u16);
void FastClearMemory(void *dst, s32 size);
s32 CompareStrings(const char *, const char *);

s32 ShowCreditsStaff(void) {
    const char *const *lines;
    s32 x, y, i;
    TextColor16 color;

    while (credits_roll0[EndingScreen.count] != NULL) {
        lines = credits_roll0[EndingScreen.count];
        switch (EndingScreen.substep) {
            case 0:
                FastClearMemory(CREDITS_MAP, 0x800);
                while (lines[EndingScreen.line] != NULL) {
                    color = TEXT_WHITE;
                    if (EndingScreen.line == 0) color = TEXT_YELLOW;
                    if (EndingScreen.count == 0) color = TEXT_GREEN;
                    TextState.large = 1;
                    SELECT_FONT_GLYPHS();
                    InitTextCanvas(30, 2);
                    x = GetTextWidth(lines[EndingScreen.line]);
                    x = (240 - x) / 2;
                    DrawText(x, 2, color + 8 | TEXT_OUTLINE, lines[EndingScreen.line]);
                    DrawText(x, 2, color, lines[EndingScreen.line]);
                    CopyTextToBg(CREDITS_LINE_TILES(EndingScreen.line), 0);
                    if (CompareStrings(lines[EndingScreen.line], blank_string) == 0)
                        EndingScreen.blank_lines++;
                    EndingScreen.line++;
                }
                y = EndingScreen.line * 3 - EndingScreen.blank_lines;
                if (EndingScreen.count == 0) y = 1;
                y = (20 - y) / 2;
                for (i = 0; i < EndingScreen.line; i++) {
                    if (CompareStrings(lines[i], blank_string) != 0) {
                        DrawEndingTextRow(y, i, 0);
                        y += 3;
                    } else {
                        y += 2;
                    }
                }
                EndingScreen.substep++;
                return 0;
                FADE_CREDITS_CASES
            default:
                EndingScreen.line = 0;
                EndingScreen.blank_lines = 0;
                EndingScreen.substep = 0;
                EndingScreen.count++;
                return 0;
        }
    }
    FastClearMemory(CREDITS_MAP, 0x800);
    REG_BLDCNT = 0;
    return 1;
}
