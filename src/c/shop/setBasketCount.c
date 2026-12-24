#include "global.h"
#include "structs/ShopState.h"

/* puts so many copies of a pack in the basket; new_visit: into an empty one */
void SetBasketCount(u16 pack, u16 count, u16 new_visit) {
    if (new_visit) FastClearMemory(&ShopState, 228);
    ShopState.basket[pack] = count;
}
