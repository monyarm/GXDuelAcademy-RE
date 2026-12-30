#ifndef GAME_QUESTION_BOX_H
#define GAME_QUESTION_BOX_H

#include "structs/DuelFieldState.h"
#include "structs/PromptState.h"
#include "video.h"

/* the box a question or message is shown in over a duel: up to 224x128 pixels, made of sprites */

void DrawQuestionBoxColumn(u16 x, u16 y, u8 width, u8 height, u16 tile);
void DrawQuestionSprites(void);

/* OBJ tiles of the box, from its left edge to the right one */
enum QuestionBoxTile
{
    BOX_LEFT = 6,
    BOX_MIDDLE = 7,
    BOX_RIGHT = 8,
    BOX_RIGHT_2 = 10, /* the last 2 tiles of the right edge */
    BOX_RIGHT_1 = 11,
};

/* where something centered in the 128 pixels the box can take starts */
#define BOX_TOP ((128 - PromptState.box_height) / 2)

#define BOX_COLUMN(x, width, tile) DrawQuestionBoxColumn(x, BOX_TOP + 8, width, PromptState.box_height, tile);

/* where a column must be for as much room right of it as there is left of one at x */
#define MIRRORED(x, width) (SCREEN_WIDTH - (width) * 8 - (x))

/* two columns that come closer as DuelFieldState.frames counts up */
#define COLUMNS_CLOSING(from, width, left, right)           \
    BOX_COLUMN(DuelFieldState.frames + (from), width, left) \
    BOX_COLUMN(MIRRORED(from, width) - DuelFieldState.frames, width, right)

/* two columns that move apart */
#define COLUMNS_OPENING(from, width, left, right)           \
    BOX_COLUMN((from) - DuelFieldState.frames, width, left) \
    BOX_COLUMN(DuelFieldState.frames + MIRRORED(from, width), width, right)

#define BOX_CENTER() BOX_COLUMN(104, 4, BOX_MIDDLE)

/* the icons of Types and Attributes to choose from */
#define ICON_PALETTE        11
#define CHOSEN_ICON_PALETTE 12

/* the arrow that shows that a text goes on, one of 4 frames; needs structs/SysState.h */
#define NEXT_ARROW_TILE() (0xD4 + (SysState.vblank_count & 12) / 4)

#endif
