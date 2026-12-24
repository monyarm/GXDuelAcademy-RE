#include "global.h"

extern const u16 kana_dakuten_rows[]; /* the first letters of the ta, sa and ka rows, Katakana and Hiragana */

s32 AddHandakuten(u16 *letter);

/* turns a Kana into the one with a dakuten (ga, za, da, ba and vu); 0 for any other letter */
s32 AddDakuten(u16 *letter) {
    s32 found = 0;
    u16 code = *letter;
    s32 i, place;

    if ((u16)AddHandakuten(letter)) {
        *letter = code + 1;
        return 1;
    }
    for (i = 0; i < 6; i++) {
        if (code >= kana_dakuten_rows[i]) {
            place = code - kana_dakuten_rows[i];
            /* the small tsu */
            if (i % 3 == 0 && place > 3) place--;
            found = 1;
            break;
        }
    }
    if (place > 10) found = 0;
    if (!found) {
        if (code == 0x8345) {
            *letter = 0x8394;
            return 1;
        }
    } else if (!(place & 1)) {
        *letter = code + 1;
        return 1;
    }
    return 0;
}
