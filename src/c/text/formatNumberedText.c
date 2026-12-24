#include "global.h"
#include "structs/TextState.h"

/* writes "number.text", filled up with spaces to a width; the length with the final 0 */
u32 FormatNumberedText(char *out, const char *text, u16 number, u16 width) {
    u16 at;
    s32 length = 0;

    out[0] = number % 10 + '0';
    at = 2;
    out[1] = '.';
    if (text != NULL) {
        while (*text) {
            out[at++] = *text++;
            length++;
        }
    }
    if (width == 0) {
        out[at++] = 0;
    } else {
        for (; length < width; length++) out[at++] = ' ';
        out[at++] = 0;
    }
    return at;
}
