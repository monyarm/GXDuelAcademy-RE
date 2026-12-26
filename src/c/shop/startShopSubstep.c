#include "global.h"
#include "game/shop_lines.h"

void ShopGreetings(void);
void ShopService(void);
const char *GetPackRecommendation(u16 pack, u16 description);

/* returns whether the keeper says something */
s32 StartShopSubstep(u16 substep) {
    switch (substep) {
        case SHOP_GREET:
            ShopGreetings();
            break;
        case SHOP_MENU:
            ShopService();
            return 1;
        case SHOP_ASK_STOP_BUYING:
            SayLine(str_dorothy_do_not_want_it, REGION_JP ? 16 : 20, 0);
            return 1;
        case SHOP_PACK_DETAILS:
            ShopDialogueShow(GetPackRecommendation(ShopState.pack, ShopState.sadie), 0, 1);
            break;
        case SHOP_ASK_BUY:
            SayLine(str_dorothy_is_this_okay, REGION_JP ? 20 : 14, 1);
            return 1;
        case SHOP_ASK_ANYTHING_ELSE:
            SayLine(str_dorothy_anything_else, REGION_JP ? 22 : 26, 1);
            return 1;
    }
    return 0;
}
