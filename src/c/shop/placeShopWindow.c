#include "global.h"

s32 PlaceShopWindow(u16 slide_position) {
    s32 scroll_offset;
    s32 window_x;
    scroll_offset = 272;
    REG_BG3HOFS = slide_position + scroll_offset;
    window_x = 272;
    return slide_position + window_x;
}
