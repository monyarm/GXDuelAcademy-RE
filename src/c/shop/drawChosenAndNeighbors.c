#include "global.h"
#include "structs/ShopState.h"

void F_080D7978(u32 x, u32 y, u16 index, u32);

void DrawChosenAndNeighbors(void) {
    F_080D7978(32, 80, ShopState.pack_place, 100);
    F_080D7978(76, 24, (ShopState.pack_place + 3) % 4, 50);
    F_080D7978(76, 136, (ShopState.pack_place + 1) % 4, 50);
}
