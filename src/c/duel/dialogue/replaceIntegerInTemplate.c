#include "global.h"

void StringConcatenateWithInt(char *text, s32 number);
void StrCat(char *dst, const char *src);

#define IS_DIGIT(c) ((c) >= '0' && (c) <= '9')

static inline void AppendNumberAndRest(char *out, const char *rest, s32 number) {
    StringConcatenateWithInt(out, number);
    StrCat(out, rest);
}

/* for a placeholder of the given length with the digit template[width_at] in it: how wide the number is with spaces in front */
static inline void InsertPaddedNumber(char *out, const char *template, s32 number, s32 width_at, s32 length) {
    s32 value = number;
    s32 digits = 0;
    s32 width = template[width_at];

    template += length;
    while (value > 0) {
        value /= 10;
        digits++;
    }
    for (; digits < width - '0'; digits++) *out++ = ' ';
    *out = 0;
    AppendNumberAndRest(out, template, number);
}

/* writes the number in place of the %d or %Nd (N wide) of a text; @c%d@c loses its colors */
void ReplaceIntegerInTemplate(char *out, const char *template, s32 number) {
    while (*template != 0) {
        if (template[0] == '@' && template[2] == '%') {
            if (template[3] == 'd') {
                *out = 0;
                template += 6;
                AppendNumberAndRest(out, template, number);
                return;
            }
            if (IS_DIGIT(template[3]) && template[4] == 'd') {
                InsertPaddedNumber(out, template, number, 3, 7);
                return;
            }
        }
        if (template[0] == '%') {
            if (template[1] == 'd') {
                *out = 0;
                template += 2;
                AppendNumberAndRest(out, template, number);
                return;
            }
            if (IS_DIGIT(template[1]) && template[2] == 'd') {
                InsertPaddedNumber(out, template, number, 1, 3);
                return;
            }
        }
        *out++ = *template++;
    }
}
