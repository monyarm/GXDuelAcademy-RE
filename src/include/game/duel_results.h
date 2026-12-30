#ifndef GAME_DUEL_RESULTS_H
#define GAME_DUEL_RESULTS_H

#include "game/text.h"

/* the screens behind a duel: a canvas for the list, and one for the line with the total below it */
void InitResultTextCanvas(u32 large);
void CopyResultCanvasToBg(void);
void InitResultLinesCanvas(void);
void CopyResultTextToBg(void);
s32 DrawPracticalExamDetails(s32 y);
u8 GetNumberWidth(u32 number, s32 digit_width);

#define DRAW_OUTLINED(x, y, color, text)             \
    DrawText(x, y, TEXT_OUTLINE | TEXT_WHITE, text); \
    DrawText(x, y, color, text)
#define DRAW_NUMBER_OUTLINED(x, y, color, number)            \
    DrawSjisNumber(x, y, TEXT_OUTLINE | TEXT_WHITE, number); \
    DrawSjisNumber(x, y, color, number)

#endif
