#include "global.h"
#include "structs/TextState.h"

s32 GetAsciiWordLength(const u8 *text);
s32 GetCharacterWidth(u32 character);
void DrawDebugCharacter(u8 character, s32 x, s32 y, u16 color);

/* draws a text of the debug font; returns how much of it, as it stops where the canvas ends */
s32 DrawDebugText(s32 first_x, s32 first_y, u16 color, const u8 *text) {
    s32 line_height = 8;
    s32 x = first_x;
    s32 y = first_y;
    s32 left = x;
    const u8 *start = text;
    u32 last = 0;

    TextState.right = 0;
    TextState.bottom = 0;
    while (*text != 0) {
        switch (*text) {
            case '\n':
            case '\r':
                x = left;
                y += TextState.line_gap + line_height;
            case '\t':
                text++;
                break;
        }
        if (TextState.wrap) {
            s32 wraps = 0;

            if (x + GetAsciiWordLength(text) > TextState.wrap_width && last <= 63) wraps = 1;
            if (x + GetCharacterWidth(*text) > TextState.wrap_width) wraps = 1;
            if (wraps) {
                x = left;
                y += TextState.line_gap + line_height;
            }
        }
        if (TextState.clip && y + line_height > TextState.wrap_height) return text - start;
        if (TextState.wrap && x == left)
            while (*text == ' ') text++;
        DrawDebugCharacter(*text, x, y, color);
        if (TextState.right < x + line_height) TextState.right = x + line_height;
        if (TextState.bottom < y + line_height) TextState.bottom = y + line_height;
        x += line_height;
        last = *text++;
    }
    return text - start;
}
