#ifndef GAME_TEXT_H
#define GAME_TEXT_H

#include "game/gfx.h"
#include "structs/SaveData.h"
#include "structs/TextState.h"

/* text is drawn in color `color` & 0xF; a character pair @0..@9 in it changes the color */
#define TEXT_LARGE 0x100

/* clear a canvas of that many tiles and choose the ROM language's font */
void InitTextCanvas(s32 width, s32 height);
void InitTextCanvasWrap(s32 width, s32 height, u16 wrap, s32 line_gap);
void InitTextCanvasArea(s32 width, s32 height, s32 wrap_width, s32 wrap_height);
void InitTextCanvasClip(s32 width, s32 height, u16 clip, s32 line_gap);
/* the same for 256-color tiles */
void InitTextCanvas8bpp(s32 width, s32 height);
/* half-width letters, for every language but Japanese (JP: from the save, as it holds the English texts too) */
#ifdef REGION_JP
#define USES_ASCII_FONT() (SAVE_LANGUAGE != 0)
#else
#define USES_ASCII_FONT() (!IS_JAPANESE_ROM())
#endif
/* the options most texts set after that */
#define SET_TEXT_FONT(wrapped, is_large, gap) \
    do {                                      \
        TextState.wrap = (wrapped);           \
        TextState.large = (is_large);         \
        TextState.line_gap = (gap);           \
        SELECT_FONT_GLYPHS();                 \
    } while (0)
/* the memory of the canvas */
void *SetTextCanvas(void *pixels);
/* draw on the canvas; returns the length of the text in bytes */
s32 DrawText(s32 x, s32 y, u16 color, const void *text);
/* the same without drawing; returns the size, height << 16 | width */
u32 MeasureText(s32 x, s32 y, u16 color, const void *text);
/* copy the canvas to tiles in VRAM: of a BG, or of sprites in 2D mapping. `background` is the color of the
   pixels without text; the Draw forms leave what is there where that is 0. */
void CopyTextToBg(void *tiles, u16 background);
void DrawTextOnBg(void *tiles, u16 background);
void CopyTextToObj(void *tiles, u16 background);
void DrawTextOnObj(void *tiles, u16 background);
s32 GetTextWidth(const void *text);
/* draws the text centred on x; with a shadow, `color` is the shadow's and `color2` the text's */
void DrawCenteredText(u16 shadowed, u16 x, u16 y, const char *text, u16 color, u16 color2);

extern const u32 card_name_offsets_lookup[];
extern const u32 card_name_offsets_jp[];
extern const char card_names[];
extern const char card_names_jp[];

static inline const char *EnglishCardName(u32 card) {
    return card_names + card_name_offsets_lookup[card];
}

/* a card's name in the language of the options */
static inline const char *CardName(u32 card) {
    if (IS_JAPANESE_ROM() && SAVE_JAPANESE_NAMES) return card_names_jp + card_name_offsets_jp[card];
    return card_names + card_name_offsets_lookup[card];
}

#endif
