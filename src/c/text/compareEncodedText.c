#include "global.h"

s32 CompareEncodedText(s8 *text, u8 *pattern) {
    u16 text_char;
    u16 pattern_char;
    u8 *pattern_ptr;
    s8 *text_ptr;
    s32 difference;
    text_ptr = text;
    pattern_ptr = pattern;
    while (1) {
        if (*pattern_ptr == 0) break;
        text_char = ReadTextChar(text_ptr);
        pattern_char = ReadTextChar(pattern_ptr);
        if (text_char != pattern_char) {
            difference = text_char - pattern_char;
            return difference;
        }
        if (*(text_ptr) >= 0) {
            text_ptr = text_ptr + 1;
            pattern_ptr = pattern_ptr + 1;
        } else {
            text_ptr = text_ptr + 2;
            pattern_ptr = pattern_ptr + 2;
        }
    }
    difference = 0;
    return difference;
}
