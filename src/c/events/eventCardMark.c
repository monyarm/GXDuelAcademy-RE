#include "global.h"
#include "structs/TextState.h"

void F_080E6CF8(u32 card, u32 arg, u32 bit_15, u32 bit_14);

s32 EventCardMark(const u16 *args) {
    u32 bit_15, bit_14;

    bit_15 = args[0] >> 15;
    bit_14 = args[0] >> 14 & 1;
    F_080E6CF8(args[0] & 0x3FFF, args[1], bit_15, bit_14);
    return 1;
}
