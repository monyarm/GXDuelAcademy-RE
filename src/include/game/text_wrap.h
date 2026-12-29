#ifndef GAME_TEXT_WRAP_H
#define GAME_TEXT_WRAP_H

#include "game/text.h"

s32 GetAsciiWordLength(const char *text);
u16 IsLineStartForbidden(u16 code);
u16 IsLineEndForbidden(u16 code);

/* whether the character must go to the next line: its word does not fit, or it would leave an opening bracket at the
   line's end or a closing one at the next line's start */
static inline s32 MustWrap(const char *text, s32 x, u16 code, u16 next) {
    s32 wraps = 0;
    s32 word;
    u16 following;
    s32 length;

    if (IS_ASCII(text)) {
        word = GetAsciiWordLength(text);
        word *= ASCII_WIDTH;
    } else word = WIDE_WIDTH;
    if (x + word > TextState.wrap_width) wraps = 1;
    if (code > 128 && IsLineEndForbidden(code)) {
        s32 next_width = ASCII_WIDTH;

        if (next > 128) next_width *= 2;
        if (x + word + next_width > TextState.wrap_width) wraps = 1;
    }
    /* the next character that is drawn */
    following = next;
    length = !IS_ASCII(text) ? 2 : 1;
    while (text[length] != 0) {
        s32 found = 0;

        switch (following) {
            case '@':
                length += 2;
                break;
            case '\t':
            case '\n':
            case '\r':
                length++;
                break;
            default:
                found = 1;
                break;
        }
        if (found == 1) break;
        following = TEXT_CODE(text + length);
    }
    if (following > 128) {
        s32 next_width = WIDE_WIDTH;

        if (x + word + next_width > TextState.wrap_width && IsLineStartForbidden(following)) wraps = 1;
    }
    return wraps;
}

#endif
