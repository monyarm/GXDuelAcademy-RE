#include "global.h"
#include "structs/TextState.h"
#include "game/duel_results.h"

extern const s32 font_desc_height[2][2];

/* how wide a number is. Digits are counted by dividing with the height of the font, 10 or 12 */
u8 GetNumberWidth(u32 number, s32 digit_width) {
    u8 width = 0;

    do {
        number /= font_desc_height[TextState.ascii][TextState.large];
        width += digit_width;
    } while (number != 0);
    return width;
}
