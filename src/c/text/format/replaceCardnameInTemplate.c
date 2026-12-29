#include "global.h"
#include "structs/SaveData.h"
#include "strings/debug_strings.h"
#include "game/exam_question.h"
#include "game/text.h"

extern const char *const type_names[];
extern const char *const attribute_names[];
s32 StringLength(const char *text);
void StrCat(char *dst, const char *src);
u16 CardIdToNumber(u16 id);

#define PUT_COLOR(color)    \
    if (colored == 1) {     \
        *out = 0;           \
        StrCat(out, color); \
        out += 2;           \
        length += 2;        \
    }

/* the name is already at its end when it is measured, so `length` leaves it out */
#define PUT_NAME()                       \
    while (*name != 0) *out++ = *name++; \
    length += StringLength(name)

#define FIND_CARD_NAME(id)                                               \
    if ((REGION_JP || IS_JAPANESE_ROM()) && SAVE_JAPANESE_NAMES)         \
        name = card_names_jp + card_name_offsets_jp[CardIdToNumber(id)]; \
    else name = card_names + card_name_offsets_lookup[CardIdToNumber(id)]

/* copies a text of the exam with names for %1 to %8 (of the question's cards, types or attributes) and $NNNN (of the
   card with that id) */
s32 ReplaceCardnameInTemplate(const u16 *question, const char *text, char *out, u16 colored) {
    s32 length = 0;
    const char *name;
    u32 id;

    while (*text != 0) {
        switch (*text) {
            case '%': {
                u32 digit;

                text++;
                digit = *text - '0';
                if (digit >= 1 && digit <= 4) id = question[digit];
                else if (digit == 5) id = question[EXAM_QUESTION_CARD_CHOICES];
                else if (digit >= 6 && digit <= 8) id = question[digit];
                else id = 0;
                text++;
                PUT_COLOR(str_text_color_2);
                if (id < 1000) {
                    if (id < 10) name = attribute_names[id];
                    else if (id >= 100 && id < 130) name = type_names[id - 100];
                } else {
                    FIND_CARD_NAME(id);
                }
                PUT_NAME();
                PUT_COLOR(str_text_color_7);
                break;
            }
            case '$':
                text++;
                id = (*text++ - '0') * 1000;
                id += (*text++ - '0') * 100;
                id += (*text++ - '0') * 10;
                id += *text - '0'; /* and is not stepped over: it would be copied behind the name */
                PUT_COLOR(str_text_color_2);
                FIND_CARD_NAME(id);
                PUT_NAME();
                PUT_COLOR(str_text_color_7);
                break;
            default:
                *out++ = *text++;
                length++;
                break;
        }
    }
    *out = 0;
    length++;
    return length;
}
