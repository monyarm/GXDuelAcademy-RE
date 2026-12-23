#include "global.h"
#include "structs/MapMenu.h"

/* the length of the ASCII word a text starts with, with the . ! ? ; : after it */
s32 GetAsciiWordLength(const char *text) {
    s32 length = 0;

    while (*text != 0) {
        s32 c = *(const s8 *)text;
        if (c < 0) goto wide;
        switch (*text) {
            case '\t':
            case '\n':
            case '\r':
            case ' ':
                goto end;
            case '%':
            case '@':
                text++;
                break;
            case '!':
            case ':':
            case ';':
            case '?':
#ifdef REGION_JP
            case '.':
#endif
                length++;
                goto end;
#ifndef REGION_JP
            case '.':
                length++;
                if (text[1] == '.') break;
                return length;
#endif
            default:
                length++;
                break;
        }
        text++;
    }
    goto end;
wide:
    if (length == 0) goto two;
    return length;
end:
    if (length == 0) goto one;
    return length;
two:
    return 2;
one:
    return 1;
}
