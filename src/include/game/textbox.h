#ifndef GAME_TEXTBOX_H
#define GAME_TEXTBOX_H

#include "structs/TextBox.h"

#define TEXT_BOX_SIZE(width, height) ((width) | (height) << 16)
#define TEXT_BOX_WIDTH(size)         ((u16)(size))
#define TEXT_BOX_HEIGHT(size)        ((u16)((size) >> 16))

/* the extra space between two lines */
static inline u32 TextBoxLineGap(const struct TextBox *box) {
    if (box->flags & TEXT_BOX_LARGE_FONT) return 4;
    return 2;
}
/* how DrawText and MeasureText are told the color and font of a box's text */
#define TEXT_BOX_FONT(box)                ((box)->flags & TEXT_BOX_LARGE_FONT ? 1 : 0)
#define TEXT_BOX_TEXT_STYLE(large, color) ((u16)((u8)(large) << 8 | (color)))

/* sizes: the width in the low half, the height in the high one, in tiles */
void InitTextBox(struct TextBox *box, void *canvas, u32 tile, u32 palette, enum TextBoxFlag flags);
void ShowTextBox(u32 size, u32 style, const void *text);
void ShowTextBoxFitted(u32 max_size, u32 style, const void *text); /* as large as the text needs */
/* runs the box for one frame; returns 1 once it has slid out again */
u16 RunTextBox(u16 close);

/* [style]: a frame's nine tiles, row by row; [style + 1]: its palette */
extern const u8 *const blue_box_set[];

/* its parts */
void LoadTextBoxPalette(u16 *palette, u16 style);
u32 MeasureTextBox(const void *text, s32 max_width, s32 max_height);
void LoadTextBoxBgFrame(u32 size);
void LoadTextBoxSpriteFrame(u32 size);
void DrawTextBoxText(const void *text);
void PlaceTextBoxOnBg(s32 x, s32 y);
void DrawTextBoxSprites(s32 x, s32 y);

#endif
