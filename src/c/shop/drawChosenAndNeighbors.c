#include "global.h"
#include "structs/ShopState.h"

void DrawPackArt(u32 x, u32 y, u16 index, u32);

void DrawChosenAndNeighbors(void) {
    DrawPackArt(32, 80, ShopState.pack_place, 100);
    DrawPackArt(76, 24, (ShopState.pack_place + 3) % 4, 50);
    DrawPackArt(76, 136, (ShopState.pack_place + 1) % 4, 50);
}
