#ifndef GAME_BASKET_H
#define GAME_BASKET_H

#include "structs/PackHeader.h"
#include "structs/SaveData.h"
#include "structs/ShopState.h"

/* one more of the shown pack fits in the basket: the shop has it and the player can pay for it */
#define CAN_ADD_PACK()                                                               \
    (ShopState.basket[ShopState.pack] + 1 <= SaveData.packs[ShopState.pack].stock && \
     ShopState.basket_count + 1 <= SHOP_BASKET_MAX &&                                \
     pack_headers[ShopState.pack].price + ShopState.basket_price <= SaveData.duel_points)

#endif
