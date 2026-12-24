#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"

extern const s32 font_desc_height[2][2];

/* step for each line of the font that fits in the height, and once more */
u8 GetTextLinesHeight(u32 height, s32 step) {
    u8 count = 0;

    do {
        height /= font_desc_height[TextState.ascii][TextState.large];
        count += step;
    } while (height != 0);
    return count;
}
