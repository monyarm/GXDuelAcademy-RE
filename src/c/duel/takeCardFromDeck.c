#include "global.h"
#include "structs/Duelist.h"

void F_0800FD80(u32 player, u32 index);

s32 TakeCardFromDeck(s32 player, s32 index, u8 *location) {
    if (index >= 0 && index < Duelist[player].deck_count) {
        *location = Duelist[player].deck[index];
        F_0800FD80(player, index);
        return 1;
    }
    return 0;
}

void F_0801005C(void) {}
