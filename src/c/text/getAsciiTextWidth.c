#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"
s32 GetAsciiTextWidth(const u8 *text) {
    s32 width = 0;
    while (*text) {
        width += 5 + TextState.large;
        text++;
    }
    return width;
}
s32 GetShiftJisTextWidth(const u8 *start) {
    s32 width = 0;
    const u8 *text = start;
    while (*text) {
        width += 10 + TextState.large * 2;
        text += 2;
    }
    return width;
}
