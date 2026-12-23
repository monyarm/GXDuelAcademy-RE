#include "global.h"
#include "structs/MapMenu.h"

extern const u16 table_17EDD44[]; /* the first letter of the ha row, Katakana and Hiragana */

/* turns a Kana of the ha row into the one with a handakuten (pa); 0 for any other letter */
s32 AddHandakuten(u16 *letter) {
    u16 code = *letter;
    s32 place;

    if (code >= table_17EDD44[0]) place = code - table_17EDD44[0];
    else if (code >= table_17EDD44[1]) place = code - table_17EDD44[1];
    else return 0;
    if (place < 16 && place % 3 == 0) {
        *letter = code + 2;
        return 1;
    }
    return 0;
}
