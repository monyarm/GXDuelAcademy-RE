#include "global.h"
#include "game/shop_lines.h"

void ShopGreetings(void);
void ShopService(void);
const char *ShopShowPacks(u16 pack, u16 description);

/* returns whether the keeper says something */
s32 StartShopSubstep(u16 substep) {
    switch (substep) {
        case 2:
            ShopGreetings();
            break;
        case 4:
            ShopService();
            return 1;
        case 8:
            SayLine(str_dorothy_do_not_want_it, REGION_JP ? 16 : 20, 0);
            return 1;
        case 9:
            ShopDialogueShow(ShopShowPacks(ShopState.pack, ShopState.sadie), 0, 1);
            break;
        case 10:
            SayLine(str_dorothy_is_this_okay, REGION_JP ? 20 : 14, 1);
            return 1;
        case 11:
            SayLine(str_dorothy_anything_else, REGION_JP ? 22 : 26, 1);
            return 1;
    }
    return 0;
}
