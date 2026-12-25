#include "global.h"
#include "game/save.h"
#include "game/text.h"

void StringConcatenateWithInt(char *text, s32 number);
void AppendFullWidthNumber(char *text, s32 number);
void StrCat(char *text, const char *more);

/* puts the number in the place of the first %d (or %5d, filled up with spaces); without `colored` the color codes before
   and after it are left out. `half_width`: numbers of two and more digits in half-width digits */
void PutNumberInText(char *dst, const char *template, s32 number, u16 colored, u16 half_width) {
    char *out = dst;
    const char *text = template;

    while (*text != 0) {
        if (*text == '@' && !colored) {
            text += 2;
            continue;
        }
        if (*text == '%') {
            if (text[1] == 'd') {
                *out = 0;
                text += 2;
                if (number > 9 && half_width) StringConcatenateWithInt(out, number);
                else if (!USES_ASCII_FONT()) AppendFullWidthNumber(out, number);
                else StringConcatenateWithInt(out, number);
                if (*text == '@' && !colored) text += 2;
                StrCat(out, text);
                return;
            }
            if ((u8)(text[1] - '0') < 10 && text[2] == 'd') {
                s32 rest = number;
                s32 digits = 0;
                char width = text[1];

                text += 3;
                while (rest > 0) {
                    rest /= 10;
                    digits++;
                }
                for (; digits < width - '0'; digits++) *out++ = ' ';
                *out = 0;
                StringConcatenateWithInt(out, number);
                if (!colored && *text == '@') text += 2;
                StrCat(out, text);
                return;
            }
        }
        *out++ = *text++;
    }
}
