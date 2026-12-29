#ifndef GAME_TEXT_H
#define GAME_TEXT_H

#include "game/gfx.h"
#include "structs/SaveData.h"
#include "structs/TextState.h"

/* Text is drawn in color `color` & 0xF; a character pair @0..@9 in it changes the color. On 4-bit tiles a
   second color in bits 4 to 7 draws a shadow. The rest of `color` are these flags. */
#define TEXT_UNREAD  0x100  /* some callers set it for the large font; nothing reads it */
#define TEXT_SHADOW  0x1000 /* a shadow in color + 8, for the colors up to 6 (DrawText only) */
#define TEXT_OUTLINE 0x2000 /* 3 pixels thick; the text itself is then drawn over it in its own color */
#define TEXT_SLANTED 0x4000
#define TEXT_BOLD    0x8000

/* The colors of the system palette (ui_system_debug_font_pal). Screens with a palette of their own, or that
   change some of these, give other meanings to the numbers. */
enum TextColor
{
    TEXT_BLUE = 1,
    TEXT_RED,
    TEXT_MAGENTA,
    TEXT_GREEN,
    TEXT_CYAN,
    TEXT_YELLOW,
    TEXT_WHITE,
    TEXT_DARK_GRAY,
    TEXT_DARK_BLUE, /* this and the next five are the colors 1 to 6 again, for TEXT_SHADOW */
    TEXT_DARK_RED,
    TEXT_DARK_MAGENTA,
    TEXT_DARK_GREEN,
    TEXT_DARK_CYAN,
    TEXT_DARK_YELLOW,
    TEXT_LIGHT_GRAY,
};
typedef enum TextColor TextColor16 __attribute__((mode(HI)));

/* what the card lists change in it (LoadCardListTextColors); 2 to 4 are black there too */
enum CardListTextColor
{
    CARD_LIST_TEXT_WHITE = 10,
    CARD_LIST_TEXT_BLACK = 11,
    CARD_LIST_TEXT_GRAY = 13,
    CARD_LIST_TEXT_BLUE = 14,
    CARD_LIST_TEXT_RED = 15,
};

/* clear a canvas of that many tiles and choose the ROM language's font */
void InitTextCanvas(s32 width, s32 height);
void InitTextCanvasWrap(s32 width, s32 height, u16 wrap, s32 line_gap);
void InitTextCanvasArea(s32 width, s32 height, s32 wrap_width, s32 wrap_height);
void InitTextCanvasClip(s32 width, s32 height, u16 clip, s32 line_gap);
/* the same for 256-color tiles */
void InitTextCanvas8bpp(s32 width, s32 height);
/* half-width letters, for every language but Japanese (JP: from the save, as it holds the English texts too) */
#define USES_ASCII_FONT() (REGION_JP ? SAVE_LANGUAGE != 0 : !IS_JAPANESE_ROM())
/* the options most texts set after that */
/* DrawOutlinedWrappedText: the room of a character */
#define TEXT_CELL(width, height) ((height) << 8 | (width))

/* the color of the text and of what is behind it */
#define TEXT_ON(color, background) ((background) << 4 | (color))

/* the character a Shift-JIS text goes on with, when its first byte is one of two */
#define SJIS_CODE(text) ((text)[0] << 8 | (text)[1])
/* of the character `text` points at: one byte up to 0x7F, else a Shift-JIS pair */
#define IS_ASCII(text)  (*(const s8 *)(text) >= 0)
#define TEXT_CODE(text) (IS_ASCII(text) ? *(text) : SJIS_CODE(text))
/* the width of a character of the font in use */
#define ASCII_WIDTH (TextState.large + 5)
#define WIDE_WIDTH  (TextState.large * 2 + 10)
s32 FindGlyph(u16 code);
/* draw a character on the canvas; return its width */
s32 DrawGlyph(s32 glyph, s32 x, s32 y, u16 color);
s32 DrawAsciiGlyph(u8 character, s32 x, s32 y, u16 color);
s32 DrawSjisGlyph(u16 character, s32 x, s32 y, u16 color);
/* the width of any character; some callers pass the character, which these do not look at */
s32 GetCharacterWidth();
s32 GetSjisGlyphWidth();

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
s32 DrawText(s32 x, s32 y, TextColor16 color, const char *text);
/* the same without drawing; returns the size, height << 16 | width */
u32 MeasureText(s32 x, s32 y, u16 color, const char *text);
u32 MeasureTextWithClip(s32 x, s32 y, u16 color, const char *text, u16 clip);
/* copy the canvas to tiles in VRAM: of a BG, or of sprites in 2D mapping. `background` is the color of the
   pixels without text; the Draw forms leave what is there where that is 0. */
void CopyTextToBg(void *tiles, u16 background);
void DrawTextOnBg(void *tiles, u16 background);
void CopyTextToObj(void *tiles, u16 background);
void DrawTextOnObj(void *tiles, u16 background);
s32 GetTextWidth(const char *text);
/* draws the text centred on x; with a shadow, `color` is the shadow's and `color2` the text's */
void DrawCenteredText(u16 shadowed, u16 x, u16 y, const char *text, u16 color, u16 color2);
/* a number in full-width or half-width digits, the last one at x */
void DrawSjisNumber(s32 x, s32 y, TextColor16 color, s32 number);
void DrawAsciiNumber(s32 x, s32 y, TextColor16 color, s32 number);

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
