#include "global.h"
#include "game/text.h"

s32 DrawTitleTextCopy(u32 x, u32 y, u16 color, const void *text) {
    return DrawText(x, y, color, text);
}
