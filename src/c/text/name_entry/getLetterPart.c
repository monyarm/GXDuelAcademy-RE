#include "global.h"
#include "game/name_entry.h"

/* the name with signed bytes; a cast of NameEntryScreen.name to s8 * changes the code */
struct SignedName
{
    u8 unk_0[4];
    s8 name[8];
};
#define IS_TWO_BYTE_LETTER(place) (((struct SignedName *)&ScreenWork)->name[place] < 0)

s32 GetLetterPart(u16 place) {
    s32 i;

    if (place >= NAME_LENGTH) return LETTER_PART_NONE;
    for (i = 0; i < place; i++) {
        if (IS_TWO_BYTE_LETTER(i)) {
            if (i == place - 1) return LETTER_PART_SECOND;
            i++;
        }
    }
    if (IS_TWO_BYTE_LETTER(place)) return LETTER_PART_FIRST;
    return LETTER_PART_WHOLE;
}
