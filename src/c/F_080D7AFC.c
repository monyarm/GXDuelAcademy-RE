#include "global.h"
#include "structs/ShopState.h"

void F_080D7978(u32 x, u32 y, u16 index, u32);

/* the chosen one of four and its neighbors */
void F_080D7AFC(void) {
    F_080D7978(32, 80, ShopState.unk_70_17, 100);
    F_080D7978(76, 24, (ShopState.unk_70_17 + 3) % 4, 50);
    F_080D7978(76, 136, (ShopState.unk_70_17 + 1) % 4, 50);
}
