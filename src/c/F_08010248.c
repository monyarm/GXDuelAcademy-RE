#include "global.h"

void F_08010248(u32 a0) {
    u8 sp0;
    if (F_08010010(a0, 0, &sp0) << 16 != 0) AddCardToHand(a0, sp0);
}
