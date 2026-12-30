#include "global.h"

u16 ParseDecimalDigitsSimple(const char *text, u16 *length);
const char *LoadDuelistShortName(u16 character);
const char *GetRankTitle(u16 rank);
const char *GetDormText(u16 dorm);
const char *LoadPlaceName(u16 room);
char *StrCopy(char *out, const char *text);

#define COLOR(code)    \
    if (colored) {     \
        *out++ = '@';  \
        *out++ = code; \
    }

/* a name in its own color, by the number with that many digits behind the code */
#define NAME(digits, color, NameOf)                   \
    text += 2;                                        \
    length = digits;                                  \
    number = ParseDecimalDigitsSimple(text, &length); \
    text += length;                                   \
    COLOR(color)                                      \
    out = StrCopy(out, NameOf(number));               \
    COLOR('7')

/* writes out the codes in a duelist's reply: $p01 a character, $l01 a rank, $y1 a dorm, $s01 a place, $m where to
   meet. Without `colored` the color codes @1 are left out too, for the text's shadow */
void ExpandDuelistReply(char *out, const char *text, u16 meeting_place, u16 colored) {
    u16 length, number;

    while (*text != 0) {
        switch (*text) {
            case '#':
                switch (text[1]) {
                    case 'n':
                    case 'k':
                    case 'r':
                        *out++ = '\n';
                        text += 2;
                        continue;
                    case '>':
                        text += 7;
                        continue;
                }
                break;
            case '$':
                switch (text[1]) {
                    case 'p':
                        NAME(2, '1', LoadDuelistShortName)
                        continue;
                    case 'l':
                        NAME(2, '3', GetRankTitle)
                        continue;
                    case 'y':
                        NAME(1, '3', GetDormText)
                        continue;
                    case 'm':
                        COLOR('2')
                        out = StrCopy(out, LoadPlaceName(meeting_place));
                        COLOR('7')
                        text += 2;
                        continue;
                    case 's':
                        NAME(2, '3', LoadPlaceName)
                        continue;
                }
                break;
            case '@':
                if (!colored) {
                    text += 2;
                    continue;
                }
                break;
        }
        *out++ = *text++;
    }
    *out = 0;
}
