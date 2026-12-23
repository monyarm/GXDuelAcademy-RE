#include "global.h"
#include "game/random.h"

#define WAS_DRAWN(n)  (drawn[(n) / 32] & 1 << (n) % 32)
#define MARK_DRAWN(n) drawn[(n) / 32] |= 1 << (n) % 32

/* writes the numbers 0 to 39 in a random order, and then 30 of them in another one */
void ShuffleEndingCards(u8 *out) {
    u32 drawn[2] = {0, 0};
    s32 i, number;

    for (i = 0; i <= 39; i++) {
        while (1) {
            number = (s32)Random() % 40;
            if (!WAS_DRAWN(number)) {
                MARK_DRAWN(number);
                break;
            }
        }
        *out++ = number;
    }
    drawn[0] = 0;
    drawn[1] = 0;
    for (i = 0; i <= 29; i++) {
        while (1) {
            number = (s32)Random() % 40;
            if (!WAS_DRAWN(number)) {
                MARK_DRAWN(number);
                break;
            }
        }
        *out++ = number;
    }
}
