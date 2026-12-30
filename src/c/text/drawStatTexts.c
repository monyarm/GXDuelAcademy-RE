#include "global.h"
#include "game/stat_text.h"
#include "game/text.h"

/* draws ATK/ and DEF/ with the texts a card has in place of the numbers ("?", "X000") */
void DrawStatTexts(u32 record) {
    const char *text;
    s32 length, i;

    DRAW_STAT_LABELS();
    DRAW_STAT_TEXTS(record)
}
