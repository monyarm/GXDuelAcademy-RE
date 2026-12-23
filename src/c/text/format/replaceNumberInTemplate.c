#include "global.h"
#include "game/save.h"
#include "game/text.h"

u8 *StrCat(u8 *dst, const u8 *src);
void AppendFullWidthNumber(u8 *dst, s32 number);
void StringConcatenateWithInt(u8 *dst, s32 number);

/* copies a text with its first %d replaced by a number */
void ReplaceNumberInTemplate(u8 *dst, const u8 *template, s32 number) {
    const u8 *src = template;

    while (*src) {
        if (*src == '%' && src[1] == 'd') {
            *dst = 0;
            src += 2;
            if (!USES_ASCII_FONT()) AppendFullWidthNumber(dst, number);
            else StringConcatenateWithInt(dst, number);
            StrCat(dst, src);
            return;
        }
        *dst = *src;
        src++;
        dst++;
    }
}
