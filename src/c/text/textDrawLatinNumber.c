#include "global.h"

s32 DrawAsciiGlyph(u8 character, s32 x, s32 y, u16 color);
s32 __divsi3(s32 numerator, s32 denominator);
s32 __modsi3(s32 numerator, s32 denominator);

void TextDrawLatinNumber(s32 x, s32 y, u16 color, s32 number, s32 digits) {
    u16 text_color = color;

    while (digits != 0) {
        x -= DrawAsciiGlyph((u8)(__modsi3(number, 10) + 0x30), x, y, text_color);
        number = __divsi3(number, 10);
        digits--;
    }
}
