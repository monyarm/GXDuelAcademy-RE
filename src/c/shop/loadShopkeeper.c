#include "global.h"
#include "game/gfx.h"
#include "structs/ShopState.h"

extern const u16 shopkeeper_dorothy_face[], shopkeeper_sadie_face[], shopkeeper_dorothy_body[],
    shopkeeper_sadie_body[];
void CardPileBackgroundLoad(void *map, u32 bank, u32 tile, u32 x, u32 y, const void *scene);
void AnimateShopkeeper(u32, u32);

void LoadShopkeeper(u16 sadie) {
    s32 y = 9;
    const u16 *data = shopkeeper_dorothy_face;
    u32 size;
    s32 i;

    if (sadie == 1) data = shopkeeper_sadie_face;
    data++;
    for (i = 0; i < SHOPKEEPER_FACE_CELLS; i++) {
        ShopState.face_banks[i][0] = *data;
        ShopState.face_banks[i][1] = HIGH_BYTE(*data);
        data++;
    }
    size = SHOPKEEPER_FACE_CELLS * 64;
    LoadDataInWordChuncks(BG_TILE_ADDRESS(1, 0x15E), data, size);
    if (sadie == 1) {
        data = shopkeeper_sadie_body;
        y = 7;
    } else data = shopkeeper_dorothy_body;
    CardPileBackgroundLoad(BG_MAP(1), 1, y, 9, 446, data);
    AnimateShopkeeper(0, 1);
}
