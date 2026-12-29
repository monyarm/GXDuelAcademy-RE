#ifndef GAME_GLYPH_H
#define GAME_GLYPH_H

#include "game/text.h"

void DrawGlyphRow(u16 bits, s32 x, s32 y, s32 color);
void DrawGlyphRowShadow(u16 bits, s32 x, s32 y, s32 color);
void DrawGlyphRowOutline(u16 bits, s32 x, s32 y, s32 color);

static inline s32 HasStyle(u8 flag) {
    return flag != 0;
}

/* draws a glyph of the full-width or the half-width font on the canvas; returns its width */
#define DEFINE_DRAW_GLYPH(name, type, is_ascii, first_glyph)          \
    s32 name(type glyph, s32 x, s32 y, u16 color) {                   \
        u8 style = color >> 8;                                        \
        s32 width;                                                    \
        s32 bold, slanted, outline, shadow;                           \
        u8 height = font_desc_height[is_ascii][TextState.large];      \
        u8 pen = color;                                               \
        s32 i, row;                                                   \
        const u16 *rows;                                              \
                                                                      \
        shadow = 0;                                                   \
        bold = HasStyle(style & HIGH_BYTE(TEXT_BOLD));                \
        slanted = HasStyle(style & HIGH_BYTE(TEXT_SLANTED));          \
        outline = HasStyle(style & HIGH_BYTE(TEXT_OUTLINE));          \
        if (pen & 0xF0 && !TextState.tiles_8bpp) {                    \
            outline = 0;                                              \
            shadow = 1;                                               \
        }                                                             \
        glyph -= first_glyph;                                         \
        TextState.ascii = is_ascii;                                   \
        SELECT_FONT_GLYPHS();                                         \
        width = font_desc_width[is_ascii][TextState.large];           \
        rows = (const u16 *)TextState.glyphs + (glyph) * height;      \
        if (slanted) x += height / 4;                                 \
        row = 0;                                                      \
        for (i = 0; i < height; i++) {                                \
            u16 bits = *rows++;                                       \
                                                                      \
            bits <<= 16 - width;                                      \
            if (bold) bits |= bits >> 1;                              \
            if (outline) {                                            \
                DrawGlyphRowOutline(bits, x, y - 1, pen);             \
                DrawGlyphRowOutline(bits, x, y, pen);                 \
                DrawGlyphRowOutline(bits, x, y + 1, pen);             \
                y++;                                                  \
            } else if (shadow) DrawGlyphRowShadow(bits, x, y++, pen); \
            else DrawGlyphRow(bits, x, y++, pen);                     \
            if (slanted) {                                            \
                row++;                                                \
                if (row & 1) x--;                                     \
            }                                                         \
        }                                                             \
        return width;                                                 \
    }

#endif
