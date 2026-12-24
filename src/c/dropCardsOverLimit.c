#include "global.h"
#include "structs/Duelist.h"
s32 CountOpponentCardsNamed(u32 player, u32 card);
s32 GetCardLimit(u32 card); /* 1 forbidden, 2 limited, 3 semi-limited */
void DropCardOverLimit(u32 card);

/* takes cards the opponent has more of than the banlist allows out of the deck */
void DropCardsOverLimit(void) {
    s32 i;

    for (i = 0; i < Duelist[1].slots_used;) {
        u32 card = Duelist[1].cards[i].card;
        s32 copies = CountOpponentCardsNamed(1, card);
        s32 limit = GetCardLimit(card);
        s32 allowed = 3;

        switch (limit) {
            case 1:
                allowed = 0;
                break;
            case 2:
                allowed = 1;
                break;
            case 3:
                allowed = 2;
                break;
        }
        if (copies > allowed) {
            for (; copies > allowed; copies--) DropCardOverLimit(card);
        } else {
            i++;
        }
    }
}
