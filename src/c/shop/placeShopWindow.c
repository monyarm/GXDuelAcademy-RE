#include "global.h"

s32 PlaceShopWindow(u16 a0) {
    s32 w0;
    s32 w1;
    w0 = 272;
    REG_BG3HOFS = a0 + w0;
    w1 = 272;
    return a0 + w1;
}
