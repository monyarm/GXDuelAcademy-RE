#include "global.h"
#include "structs/PasswordCost.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"

u16 FindCardByPassword(u32 password, u32);
s32 FindPasswordCost(u16 card);

s32 CheckPassword(void) {
    u32 password = 0;
    s32 i;
    u16 card;

    for (i = 0; i < 8; i++) {
        password <<= 4;
        password += PASSWORD_SCREEN->digits[i];
    }
    card = FindCardByPassword(password, 0);
    if (card == 0) PASSWORD_SCREEN->message = PASSWORD_UNKNOWN;
    else {
        s32 cost;

        PASSWORD_SCREEN->card = card;
        PASSWORD_SCREEN->price = 1000;
        cost = FindPasswordCost(card);
        if (cost >= 0) {
            if (password_costs[cost].blocked) {
                PASSWORD_SCREEN->message = PASSWORD_BLOCKED;
                return 0;
            }
            PASSWORD_SCREEN->price = password_costs[cost].cost;
        }
        if (!SaveData.cards[card - 1].password_used) return 1;
        PASSWORD_SCREEN->message = PASSWORD_USED;
    }
    return 0;
}
