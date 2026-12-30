#include "global.h"
#include "structs/ShopState.h"
#include "game/basket.h"
#include "game/gfx.h"
#include "structs/SysState.h"

void AddFlippedOamEntry(u32 position, u16 shape, u16 tile, u16 flip);

#define UP_ARROW_TILE     0x32
#define LESS_ARROW_TILE   0x70
#define ARROW_TILE(first) OBJ_TILE((first) + frame * 2, 0, 1)

/* the arrows above and below the wheel, and those beside the number of packs while it can go down or up */
void DrawPackWheelArrows(void) {
    u16 frame = SysState.vblank_count / 8 % 3;
    s32 x, y;

    if (!ShopState.single_pack && ShopState.turn_direction == SHOP_TURN_IDLE) {
        AddOamEntry(POSITION(22, 17), OBJ_16x16, ARROW_TILE(UP_ARROW_TILE));
        AddFlippedOamEntry(POSITION(22, 126), OBJ_16x16, ARROW_TILE(UP_ARROW_TILE), OBJ_ATTR1_VFLIP);
    }
    x = 78;
    y = 100;
    if (ShopState.basket[ShopState.pack] != 0)
        AddFlippedOamEntry(POSITION(x, y), OBJ_16x8, ARROW_TILE(LESS_ARROW_TILE), OBJ_ATTR1_HFLIP);
    x = 113;
    if (CAN_ADD_PACK()) AddOamEntry(POSITION(x, y), OBJ_16x8, ARROW_TILE(LESS_ARROW_TILE));
}
