#include "global.h"
#include "structs/Duelist.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"

/* keeps the first card shown of a hand of more than 10 cards in range */
void ClampFirstHandCard(s32 player) {
    s32 count = Duelist[player].hand_count;

    if (count > 10) {
        if (DuelFieldState.first_hand_card[player] > count - 10)
            DuelFieldState.first_hand_card[player] = count - 10;
    } else DuelFieldState.first_hand_card[player] = 0;
}
