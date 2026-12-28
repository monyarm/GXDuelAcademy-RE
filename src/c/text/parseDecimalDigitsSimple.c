#include "global.h"
#include "structs/TextState.h"

/* reads up to *length digits and stores in *length how many there were */
u16 ParseDecimalDigitsSimple(const u8 *text, u16 *length) {
    u16 value = 0;
    s32 i;

    for (i = 0; i < *length; i++) {
        u8 digit = text[i];

        if ((u8)(digit - '0') > 9) {
            *length = i;
            break;
        }
        value *= 10;
        value += (u16)(digit - '0');
    }
    return value;
}
