#ifndef GAME_CREDITS_H
#define GAME_CREDITS_H

#include "global.h"
#include "game/text.h"
#include "structs/EndingScreen.h"
#include "structs/TextState.h"

#define CREDITS_MAP (BG_MAP(31))
/* a line has a canvas of 30 x 2 tiles */
#define CREDITS_LINE_TILES(line) ((u8 *)&VRAM + 0x8000 + ((line) * 60 + 1) * 32)

/* steps 1 to 4 of a page of credits: the text fades in, stays, fades out, and the screen stays empty */
#define FADE_CREDITS_CASES                                                                     \
    case 1:                                                                                    \
        EndingScreen.timer++;                                                                  \
        REG_BLDALPHA = BLEND_WEIGHTS(EndingScreen.timer >> 1, 16 - (EndingScreen.timer >> 1)); \
        if (EndingScreen.timer > 31) {                                                         \
            EndingScreen.timer = 0;                                                            \
            EndingScreen.substep++;                                                            \
        }                                                                                      \
        return 0;                                                                              \
    case 2:                                                                                    \
        if (EndingScreen.timer++ > 191) {                                                      \
            EndingScreen.timer = 0;                                                            \
            EndingScreen.substep++;                                                            \
        }                                                                                      \
        return 0;                                                                              \
    case 3:                                                                                    \
        EndingScreen.timer++;                                                                  \
        REG_BLDALPHA = BLEND_WEIGHTS(16 - (EndingScreen.timer >> 1), EndingScreen.timer >> 1); \
        if (EndingScreen.timer > 31) {                                                         \
            EndingScreen.timer = 0;                                                            \
            EndingScreen.substep++;                                                            \
        }                                                                                      \
        return 0;                                                                              \
    case 4:                                                                                    \
        if (EndingScreen.timer++ > 95) {                                                       \
            EndingScreen.timer = 0;                                                            \
            EndingScreen.substep++;                                                            \
        }                                                                                      \
        return 0;

void DrawEndingTextRow(s32 row, s32 line, u16 blank);
void ScrollInEmptyCreditsLine(void);

/* draws the next line of a block below the screen, to be scrolled in; `choose_color` sets `color` */
#define DRAW_CREDITS_LINE(text, choose_color)                              \
    do {                                                                   \
        s32 x, row;                                                        \
        TextColor16 color;                                                 \
                                                                           \
        EndingScreen.scrolling = 1;                                        \
        color = TEXT_WHITE;                                                \
        choose_color;                                                      \
        TextState.large = 1;                                               \
        SELECT_FONT_GLYPHS();                                              \
        InitTextCanvas(30, 2);                                             \
        x = GetTextWidth(text);                                            \
        x = (240 - x) / 2;                                                 \
        TextState.pixels_4bpp = 1;                                         \
        DrawText(x, 2, color + 8 | TEXT_OUTLINE, text);                    \
        DrawText(x, 2, color, text);                                       \
        CopyTextToBg(CREDITS_LINE_TILES(EndingScreen.lines_drawn & 7), 0); \
        TextState.pixels_4bpp = 0;                                         \
        row = EndingScreen.scroll_row + 20;                                \
        row %= 32;                                                         \
        DrawEndingTextRow(row, EndingScreen.lines_drawn & 7, 0);           \
        EndingScreen.line++;                                               \
        EndingScreen.lines_drawn++;                                        \
        EndingScreen.scroll_row += 3;                                      \
    } while (0)

#define NEXT_CREDITS_BLOCK()         \
    do {                             \
        EndingScreen.line = 0;       \
        EndingScreen.rows_after = 0; \
        EndingScreen.substep = 0;    \
        EndingScreen.count++;        \
    } while (0)

#endif
