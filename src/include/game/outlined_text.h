#ifndef GAME_OUTLINED_TEXT_H
#define GAME_OUTLINED_TEXT_H

#include "game/text.h"

s32 GetAsciiWordLength(const char *text);
/* u16, but the texts with an outline do not know it */
s32 IsLineStartForbidden(u16 code);
s32 IsLineEndForbidden(u16 code);

/* draws a text with an outline in cells of a fixed size (TEXT_CELL), up to `width` tiles wide; the y of its last
   line (DuelFieldState.prompt_line_x: where that ends) */
u32 DrawOutlinedWrappedText(s32 left, s32 top, u32 width, u16 cell, const char *text);

/* the color @0 to @6 and @F choose in a text with an outline */
static inline u32 OutlinedTextColor(char code) {
    switch (code) {
        case '5':
            return 10;
        case '6':
            return 5;
        case '2':
            return 3;
        case '1':
            return 8;
        case 'F':
            return 7;
        case '0':
            return 1;
        default:
            return 15;
    }
}

#endif
