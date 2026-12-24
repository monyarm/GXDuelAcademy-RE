#ifndef GAME_NAME_BAR_H
#define GAME_NAME_BAR_H

#include "game/gfx.h"
#include "game/text.h"

s32 StringLength(const char *text);
void DrawSjisGlyph(u32 character, s32 x, s32 y, u32 color);
void DrawAsciiGlyph(u32 character, s32 x, s32 y, u32 color);

/* draws a name on the canvas for the bar at the bottom of the field, outlined in the color of player 0 or 1; one
   wider than the bar is cut off */
#define DRAW_NAME_IN_BAR(name, length, player)                                  \
    if (length <= 36) {                                                         \
        DrawText(1, 1, player == 0 ? 0x2008 : 0x2003, name);                    \
        DrawText(1, 1, 15, name);                                               \
    } else {                                                                    \
        s32 x = 1, i;                                                           \
                                                                                \
        for (i = 0; i <= 35; i++) {                                             \
            if (IS_JAPANESE_ROM()) {                                            \
                u32 character = name[0] << 8 | name[1];                         \
                                                                                \
                DrawSjisGlyph(character, x, 1, player == 0 ? 0x2C08 : 0x2C03);  \
                DrawSjisGlyph(character, x, 1, 0xC0F);                          \
                x += 12;                                                        \
                name++;                                                         \
                i++;                                                            \
            } else {                                                            \
                if (*name != ' ') {                                             \
                    DrawAsciiGlyph(*name, x, 1, player == 0 ? 0x2C08 : 0x2C03); \
                    DrawAsciiGlyph(*name, x, 1, 0xC0F);                         \
                }                                                               \
                x += 6;                                                         \
            }                                                                   \
            name++;                                                             \
        }                                                                       \
    }                                                                           \
    CopyTextToObj((u8 *)&OBJ_VRAM + 0x2800, 0)

#endif
