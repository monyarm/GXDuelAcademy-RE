#include "global.h"

/* writes a number into a BG map from its last digit to the left, with zeros or blanks before it */
void WriteNumberToBgMap(u16 *map, u16 number, u16 digits, u16 zeros) {
    s32 i;

    if (zeros) {
        for (i = 0; i < digits; i++) {
            *map = (number % 10 + 170) | 0x3000;
            number /= 10;
            map--;
        }
    } else {
        for (i = 0; i < digits; i++) map[-i] = 0;
        do {
            *map-- = (number % 10 + 170) | 0x3000;
            number /= 10;
        } while (number != 0);
    }
}
