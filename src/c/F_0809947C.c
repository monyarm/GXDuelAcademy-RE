#include "global.h"
#include "structs/Duelist.h"
#include "structs/DuelField.h"

void F_080993B4(u32 position, u32 number, u32, u32, u32, u32);

/* draws the number of cards in the player's hand */
void F_0809947C(u8 player) {
    u32 count = Duelist[player].hand_count;

    F_080993B4((116 - player * 104) << 16 | 231, count, 3, 2, 1, 1);
}
