#include "global.h"
#include "game/card_list.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

void PushCardListCommand(u32, u32, u32, u32);

#define RESET_HOLD()                \
    CardListScreen.unk_180C_10 = 0; \
    CardListScreen.unk_180C_9 = 0;  \
    CardListScreen.unk_180C_18 = 0; \
    CardListScreen.unk_180C_11 = 0

/* the keys that are held in a duel's card list: B and R */
void DuelCardListHoldKeys(void) {
    switch (CardListScreen.unk_1818_1) {
        case 0:
            if (SysState.keys_pressed & KEY_B) {
                RESET_HOLD();
                CardListScreen.unk_180C_9 = 1;
            }
            if (SysState.keys_pressed & KEY_R) {
                RESET_HOLD();
                CardListScreen.unk_180C_10 = 1;
            }
            break;
        case 8:
            if (!(SysState.keys_held & KEY_B)) PushCardListCommand(18, CardListScreen.unk_18EC, 0, 0);
            break;
        case 7:
            if (!(SysState.keys_held & KEY_R)) PushCardListCommand(15, 0, 0, 0);
            break;
    }
}
