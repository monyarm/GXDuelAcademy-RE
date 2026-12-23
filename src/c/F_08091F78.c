#include "global.h"
#include "structs/Duelist.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"

/* keeps the first card shown of a hand of more than 10 cards in range */
void F_08091F78(s32 player) {
    s32 count = Duelist[player].hand_count;

    if (count > 10) {
        if (DuelFieldState.unk_2B[player] > count - 10) DuelFieldState.unk_2B[player] = count - 10;
    } else DuelFieldState.unk_2B[player] = 0;
}
