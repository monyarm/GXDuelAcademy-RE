#include "global.h"
#include "structs/ScreenWork.h"

extern const u8 unsuitable_words[];
extern const u32 unsuitable_word_offsets[REGION_JP ? 1 : 2]; /* sorted */
s32 CompareEncodedText(s8 *text, const u8 *pattern);

#define COMPARE_WITH(index)                                   \
    word = unsuitable_word_offsets[index] + unsuitable_words; \
    order = CompareEncodedText((s8 *)&NAME_ENTRY_SCREEN->name[at], word)

/* whether one of the words begins at letter `at` of the entered name. Nothing calls it: IsNameUnsuitable, right behind
   it, always says no */
s32 IsUnsuitableWordAt(u16 at) {
    s32 low = 0;
    s32 high = (s32)ARRAY_SIZE(unsuitable_word_offsets) - 1;
    const u8 *word;
    s32 order;

    for (;;) {
        s32 middle = (low + high) / 2;
        s32 side;

        COMPARE_WITH(middle);
        side = order;
        if (side == 0) return 1;
        COMPARE_WITH(low);
        if (order == 0) return 1;
        COMPARE_WITH(high);
        if (order == 0) return 1;
        if (low == high) return 0;
        if (side > 0) low = middle;
        if (side < 0) high = middle;
        if ((low + high) / 2 == middle) low = high;
    }
}
